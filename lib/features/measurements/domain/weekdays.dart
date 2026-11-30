import 'package:meta/meta.dart';

/// Conjunto de dias da semana (os dias de medição de uma ETA). Guardado como
/// máscara: bit 0 = segunda … bit 6 = domingo.
@immutable
class Weekdays {
  const Weekdays._(this.mask);

  /// [days] de `DateTime.monday` a `DateTime.sunday`; repetidos não contam.
  factory Weekdays(Iterable<int> days) {
    var mask = 0;
    for (final day in days) {
      if (day < DateTime.monday || day > DateTime.sunday) {
        throw ArgumentError.value(day, 'days', 'dia da semana');
      }
      mask |= _bit(day);
    }
    return Weekdays._(mask);
  }

  /// De 0 a 127; fora disso [ArgumentError].
  factory Weekdays.fromMask(int mask) {
    if (mask < 0 || mask > all.mask) {
      throw ArgumentError.value(mask, 'mask', 'Weekdays');
    }
    return Weekdays._(mask);
  }

  static const none = Weekdays._(0);
  static const all = Weekdays._(127);

  final int mask;

  bool get isEmpty => mask == 0;

  bool contains(int weekday) => mask & _bit(weekday) != 0;

  /// De segunda a domingo.
  List<int> get days => [
    for (var d = DateTime.monday; d <= DateTime.sunday; d++)
      if (contains(d)) d,
  ];

  static int _bit(int weekday) => 1 << (weekday - 1);

  @override
  bool operator ==(Object other) => other is Weekdays && other.mask == mask;

  @override
  int get hashCode => mask.hashCode;

  @override
  String toString() => 'Weekdays($days)';
}
