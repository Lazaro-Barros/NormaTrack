enum MovementType {
  inbound('inbound'),
  consumption('consumption');

  const MovementType(this.code);
  final String code;

  static MovementType fromCode(String code) =>
      values.singleWhere((type) => type.code == code);

  BigInt delta(StockQuantity quantity) => switch (this) {
    inbound => BigInt.from(quantity.milliunits),
    consumption => -BigInt.from(quantity.milliunits),
  };
}

/// Quantidade positiva de um lançamento, expressa em milésimos da unidade.
class StockQuantity {
  const StockQuantity._(this.milliunits);

  // TODO(RF-PCT-03): confirmar o limite e a escala de três casas (C34).
  static const fractionDigits = 3;
  static const integerDigits = 6;
  static const scale = 1000;
  static const maxMilliunits = 999999999;

  final int milliunits;

  factory StockQuantity.fromMilliunits(int value) {
    RangeError.checkValueInInterval(value, 1, maxMilliunits, 'milliunits');
    return StockQuantity._(value);
  }

  static final _decimal = RegExp(r'^([0-9]{0,6})(?:[,.]([0-9]{0,3}))?$');

  static StockQuantity? tryParse(String text) {
    final match = _decimal.firstMatch(text.trim());
    if (match == null) return null;
    final whole = int.tryParse(match[1]!) ?? 0;
    final fraction = int.parse((match[2] ?? '').padRight(fractionDigits, '0'));
    final value = whole * scale + fraction;
    return value == 0 ? null : StockQuantity._(value);
  }
}

enum MovementFailure { invalidDate, invalidInvoice, insufficientStock }

class MovementException implements Exception {
  const MovementException(this.failure);

  final MovementFailure failure;
}

class ControlledProductMovement {
  const ControlledProductMovement({
    required this.id,
    required this.type,
    required this.date,
    required this.quantity,
    required this.position,
    this.invoiceNumber,
  });

  final String id;
  final MovementType type;
  final DateTime date;
  final StockQuantity quantity;
  final int position;
  final String? invoiceNumber;

  BigInt get delta => type.delta(quantity);
}

class MonthlyStockSummary {
  MonthlyStockSummary({
    required this.opening,
    required this.inbound,
    required this.consumed,
    required this.movements,
  });

  final BigInt opening;
  final BigInt inbound;
  final BigInt consumed;
  final List<ControlledProductMovement> movements;

  BigInt get closing => opening + inbound - consumed;
}

class StockHistory {
  const StockHistory(this.movements);

  /// Movimentações em ordem crescente de data e de posição dentro do dia.
  final List<ControlledProductMovement> movements;

  BigInt get available => movements.fold(
    BigInt.zero,
    (balance, movement) => balance + movement.delta,
  );

  MonthlyStockSummary summarize(DateTime month) {
    final start = DateTime(month.year, month.month);
    final end = DateTime(month.year, month.month + 1);
    var opening = BigInt.zero;
    var inbound = BigInt.zero;
    var consumed = BigInt.zero;
    final records = <ControlledProductMovement>[];
    for (final movement in movements) {
      if (movement.date.isBefore(start)) {
        opening += movement.delta;
      } else if (movement.date.isBefore(end)) {
        records.add(movement);
        if (movement.type == MovementType.inbound) {
          inbound += movement.delta;
        } else {
          consumed -= movement.delta;
        }
      } else {
        break;
      }
    }
    return MonthlyStockSummary(
      opening: opening,
      inbound: inbound,
      consumed: consumed,
      movements: List.unmodifiable(records),
    );
  }

  /// Valida a inclusão e retorna a próxima posição no dia.
  int positionFor(DateTime date, MovementType type, StockQuantity quantity) {
    // TODO(RF-PCT-03): confirmar inclusão retroativa, ordem no mesmo dia
    // e política sem edição, exclusão ou estorno (C34).
    var balance = BigInt.zero;
    var position = 0;
    var next = 0;
    for (; next < movements.length; next++) {
      final movement = movements[next];
      if (movement.date.isAfter(date)) break;
      balance += movement.delta;
      if (movement.date == date) position = movement.position + 1;
    }
    balance += type.delta(quantity);
    _requireNonNegative(balance);
    for (; next < movements.length; next++) {
      balance += movements[next].delta;
      _requireNonNegative(balance);
    }
    return position;
  }

  void _requireNonNegative(BigInt balance) {
    if (balance.isNegative) {
      throw const MovementException(MovementFailure.insufficientStock);
    }
  }
}
