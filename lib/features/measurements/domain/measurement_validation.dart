import 'package:meta/meta.dart';

import 'measurement.dart';
import 'measurement_context.dart';
import 'measurement_parameter.dart';

enum ParameterField { name, frequency, limitMin, limitMax, wasteClass }

enum ParameterFieldErrorType {
  required,
  invalid,
  duplicate,
  limitsInverted,
  locked,
}

@immutable
class ParameterFieldError {
  const ParameterFieldError(this.field, this.type);

  final ParameterField field;
  final ParameterFieldErrorType type;

  @override
  bool operator ==(Object other) =>
      other is ParameterFieldError &&
      other.field == field &&
      other.type == type;

  @override
  int get hashCode => Object.hash(field, type);

  @override
  String toString() => 'ParameterFieldError(${field.name}, ${type.name})';
}

enum EntryField { value, stored, note }

enum EntryFieldErrorType { required, invalid }

@immutable
class EntryFieldError {
  const EntryFieldError(this.field, this.type);

  final EntryField field;
  final EntryFieldErrorType type;

  @override
  bool operator ==(Object other) =>
      other is EntryFieldError && other.field == field && other.type == type;

  @override
  int get hashCode => Object.hash(field, type);

  @override
  String toString() => 'EntryFieldError(${field.name}, ${type.name})';
}

final _spaces = RegExp(r'\s+');

String? _clean(String? text) {
  final cleaned = text?.trim().replaceAll(_spaces, ' ');
  return cleaned == null || cleaned.isEmpty ? null : cleaned;
}

/// Nome e unidade sem espaços sobrando (unidade vazia vira `null`) e data de
/// início sem hora.
MeasurementParameterInput normalizeParameterInput(
  MeasurementParameterInput input,
) {
  final start = input.startDate;
  return MeasurementParameterInput(
    name: _clean(input.name) ?? '',
    unit: _clean(input.unit),
    frequency: input.frequency,
    startDate: DateTime(start.year, start.month, start.day),
    limitMin: input.limitMin,
    limitMax: input.limitMax,
    wasteClass: input.wasteClass,
  );
}

/// Valida um input já normalizado do [context]. Duplicado e frequência
/// travada são verificados no repositório. Lista vazia = válido.
List<ParameterFieldError> validateParameter(
  MeasurementParameterInput input,
  MeasurementContext context,
) {
  final min = input.limitMin;
  final max = input.limitMax;
  final waste = context == MeasurementContext.waste;
  return [
    if (input.name.isEmpty)
      const ParameterFieldError(
        ParameterField.name,
        ParameterFieldErrorType.required,
      ),
    if (!context.frequencies.contains(input.frequency))
      const ParameterFieldError(
        ParameterField.frequency,
        ParameterFieldErrorType.invalid,
      ),
    // TODO(RF-AMB-03): resíduos sem limites (suposição, C29).
    if (min != null && (waste || !min.isFinite))
      const ParameterFieldError(
        ParameterField.limitMin,
        ParameterFieldErrorType.invalid,
      ),
    if (max != null && (waste || !max.isFinite))
      const ParameterFieldError(
        ParameterField.limitMax,
        ParameterFieldErrorType.invalid,
      )
    else if (min != null && max != null && min.isFinite && min > max)
      const ParameterFieldError(
        ParameterField.limitMax,
        ParameterFieldErrorType.limitsInverted,
      ),
    if (waste && input.wasteClass == null)
      const ParameterFieldError(
        ParameterField.wasteClass,
        ParameterFieldErrorType.required,
      ),
    if (!waste && input.wasteClass != null)
      const ParameterFieldError(
        ParameterField.wasteClass,
        ParameterFieldErrorType.invalid,
      ),
  ];
}

/// Nota sem espaços sobrando; vazia vira `null`.
MeasurementEntry normalizeEntry(MeasurementEntry entry) => MeasurementEntry(
  value: entry.value,
  stored: entry.stored,
  note: _clean(entry.note),
);

/// Valida uma entrada já normalizada do [context]: sem valor, a justificativa
/// é obrigatória (C26); valores de resíduos e de estações (ETE e ETA) não são
/// negativos (C29, C31); em resíduos, gerada ([MeasurementEntry.value]) e
/// armazenada ([MeasurementEntry.stored]) vêm juntas e não são negativas
/// (C29); fora de resíduos não há armazenada. Lista vazia = válido.
List<EntryFieldError> validateEntry(
  MeasurementEntry entry,
  MeasurementContext context,
) {
  final value = entry.value;
  final stored = entry.stored;
  final waste = context == MeasurementContext.waste;
  final nonNegative = waste || context.usesStation;
  bool bad(double v) => !v.isFinite || (nonNegative && v < 0);
  return [
    if (value == null && stored == null && entry.note == null)
      const EntryFieldError(EntryField.note, EntryFieldErrorType.required),
    if (value != null && bad(value))
      const EntryFieldError(EntryField.value, EntryFieldErrorType.invalid),
    if (waste && value == null && stored != null)
      const EntryFieldError(EntryField.value, EntryFieldErrorType.required),
    if (!waste && stored != null)
      const EntryFieldError(EntryField.stored, EntryFieldErrorType.invalid)
    else if (stored != null && bad(stored))
      const EntryFieldError(EntryField.stored, EntryFieldErrorType.invalid),
    if (waste && value != null && stored == null)
      const EntryFieldError(EntryField.stored, EntryFieldErrorType.required),
  ];
}
