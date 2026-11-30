import 'package:meta/meta.dart';

import 'measurement_context.dart';
import 'treatment_station.dart';

enum StationField { name, frequency, weekdays }

enum StationFieldErrorType { required, invalid, duplicate, locked }

@immutable
class StationFieldError {
  const StationFieldError(this.field, this.type);

  final StationField field;
  final StationFieldErrorType type;

  @override
  bool operator ==(Object other) =>
      other is StationFieldError && other.field == field && other.type == type;

  @override
  int get hashCode => Object.hash(field, type);

  @override
  String toString() => 'StationFieldError(${field.name}, ${type.name})';
}

final _spaces = RegExp(r'\s+');

/// Nome sem espaços sobrando.
TreatmentStationInput normalizeStationInput(TreatmentStationInput input) =>
    TreatmentStationInput(
      name: input.name.trim().replaceAll(_spaces, ' '),
      frequency: input.frequency,
      weekdays: input.weekdays,
    );

/// Valida um input já normalizado de uma estação do [context]: a frequência
/// precisa ser uma das do tipo; a ETA tem ao menos um dia de medição e a ETE
/// não tem dias. Duplicado e frequência travada são verificados no
/// repositório. Lista vazia = válido.
List<StationFieldError> validateStation(
  TreatmentStationInput input,
  MeasurementContext context,
) {
  final daily = context == MeasurementContext.water;
  return [
    if (input.name.isEmpty)
      const StationFieldError(
        StationField.name,
        StationFieldErrorType.required,
      ),
    if (!context.frequencies.contains(input.frequency))
      const StationFieldError(
        StationField.frequency,
        StationFieldErrorType.invalid,
      ),
    if (daily && input.weekdays.isEmpty)
      const StationFieldError(
        StationField.weekdays,
        StationFieldErrorType.required,
      ),
    if (!daily && !input.weekdays.isEmpty)
      const StationFieldError(
        StationField.weekdays,
        StationFieldErrorType.invalid,
      ),
  ];
}
