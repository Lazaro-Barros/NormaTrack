import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

import 'measurement_context.dart';
import 'measurement_frequency.dart';
import 'measurement_period.dart';
import 'weekdays.dart';

/// Dias de medição de uma ETA a partir de uma data. Mudar os dias cria uma
/// vigência nova e não altera o passado (C30).
@immutable
class StationSchedule {
  const StationSchedule({required this.startDate, required this.weekdays});

  /// Primeiro dia em que vale. Só a data, local.
  final DateTime startDate;
  final Weekdays weekdays;

  @override
  bool operator ==(Object other) =>
      other is StationSchedule &&
      other.startDate == startDate &&
      other.weekdays == weekdays;

  @override
  int get hashCode => Object.hash(startDate, weekdays);

  @override
  String toString() => 'StationSchedule($startDate, $weekdays)';
}

/// Dados editáveis da estação. Usado para criar e para editar.
@immutable
class TreatmentStationInput {
  const TreatmentStationInput({
    required this.name,
    required this.frequency,
    this.weekdays = Weekdays.none,
  });

  final String name;
  final MeasurementFrequency frequency;

  /// Dias de medição; só na ETA (obrigatórios lá).
  final Weekdays weekdays;

  @override
  bool operator ==(Object other) =>
      other is TreatmentStationInput &&
      other.name == name &&
      other.frequency == frequency &&
      other.weekdays == weekdays;

  @override
  int get hashCode => Object.hash(name, frequency, weekdays);

  @override
  String toString() =>
      'TreatmentStationInput($name, ${frequency.code}, $weekdays)';
}

/// Estação de tratamento de uma empresa (RF-AMB-07): ETE
/// ([MeasurementContext.effluent]) ou ETA ([MeasurementContext.water]). Uma
/// empresa pode ter várias (C8).
@immutable
class TreatmentStation {
  TreatmentStation({
    required this.id,
    required this.companyId,
    required this.context,
    required this.name,
    required this.frequency,
    Iterable<StationSchedule> schedules = const [],
    this.archivedAt,
    required this.createdAt,
    required this.updatedAt,
  }) : schedules = List.unmodifiable(schedules.sortedBy((s) => s.startDate));

  final String id;
  final String companyId;

  /// Tipo da estação.
  final MeasurementContext context;
  final String name;

  /// Vale para todos os parâmetros da estação.
  final MeasurementFrequency frequency;

  /// Vigências dos dias de medição, da mais antiga à mais nova. Vazia na ETE.
  final List<StationSchedule> schedules;

  /// UTC. `null` = ativa.
  final DateTime? archivedAt;

  /// UTC.
  final DateTime createdAt;

  /// UTC.
  final DateTime updatedAt;

  bool get isArchived => archivedAt != null;

  /// Dias da vigência mais nova.
  Weekdays get weekdays => schedules.lastOrNull?.weekdays ?? Weekdays.none;

  /// Dias que valiam em [date]; nenhum antes da primeira vigência.
  Weekdays weekdaysOn(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return schedules
            .lastWhereOrNull((s) => !s.startDate.isAfter(day))
            ?.weekdays ??
        Weekdays.none;
  }

  /// Se o [period] cobra lançamento: na diária, só nos dias de medição que
  /// valiam naquele dia; nas demais, sempre.
  bool chargesOn(MeasurementPeriod period) =>
      frequency != MeasurementFrequency.daily ||
      weekdaysOn(period.start).contains(period.start.weekday);

  /// Para editar: `toInput()` → alterar → `updateStation()`.
  TreatmentStationInput toInput() => TreatmentStationInput(
    name: name,
    frequency: frequency,
    weekdays: weekdays,
  );

  @override
  bool operator ==(Object other) =>
      other is TreatmentStation &&
      other.id == id &&
      other.companyId == companyId &&
      other.context == context &&
      other.name == name &&
      other.frequency == frequency &&
      const ListEquality<StationSchedule>().equals(
        other.schedules,
        schedules,
      ) &&
      other.archivedAt == archivedAt &&
      other.createdAt == createdAt &&
      other.updatedAt == updatedAt;

  @override
  int get hashCode => Object.hash(
    id,
    companyId,
    context,
    name,
    frequency,
    const ListEquality<StationSchedule>().hash(schedules),
    archivedAt,
    createdAt,
    updatedAt,
  );

  @override
  String toString() =>
      'TreatmentStation($id, ${context.code}, $name, ${frequency.code})';
}
