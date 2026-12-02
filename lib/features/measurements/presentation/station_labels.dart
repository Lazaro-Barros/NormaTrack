import '../../../app/formatters/decimal_input_formatter.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_period.dart';
import 'measurement_labels.dart';
import '../domain/measurement_parameter.dart';
import '../domain/treatment_station.dart';
import '../domain/weekdays.dart';

/// Dias abreviados, de segunda a domingo (`DateTime.weekday`).
const weekdayShortLabels = {
  DateTime.monday: 'Seg',
  DateTime.tuesday: 'Ter',
  DateTime.wednesday: 'Qua',
  DateTime.thursday: 'Qui',
  DateTime.friday: 'Sex',
  DateTime.saturday: 'Sáb',
  DateTime.sunday: 'Dom',
};

/// Dias por extenso, para o leitor de tela.
const weekdayLongLabels = {
  DateTime.monday: 'segunda-feira',
  DateTime.tuesday: 'terça-feira',
  DateTime.wednesday: 'quarta-feira',
  DateTime.thursday: 'quinta-feira',
  DateTime.friday: 'sexta-feira',
  DateTime.saturday: 'sábado',
  DateTime.sunday: 'domingo',
};

/// "Todos os dias", "Segunda a sexta", "Segunda a sábado" ou "Seg, qua, sex".
String weekdaysLabel(Weekdays w) {
  if (w == Weekdays.all) return 'Todos os dias';
  if (w == Weekdays([1, 2, 3, 4, 5])) return 'Segunda a sexta';
  if (w == Weekdays([1, 2, 3, 4, 5, 6])) return 'Segunda a sábado';
  final list = w.days
      .map((d) => weekdayShortLabels[d]!.toLowerCase())
      .join(', ');
  return list.isEmpty ? list : list[0].toUpperCase() + list.substring(1);
}

/// "Nenhum parâmetro", "1 parâmetro", "3 parâmetros".
String parameterCount(int n) => switch (n) {
  0 => 'Nenhum parâmetro',
  1 => '1 parâmetro',
  _ => '$n parâmetros',
};

/// "1 estação" / "3 estações".
String stationCount(int n) => '$n ${n == 1 ? 'estação' : 'estações'}';

/// Quando a estação lança: os dias na ETA, a frequência na ETE.
String _schedule(TreatmentStation s) => s.context == MeasurementContext.water
    ? weekdaysLabel(s.weekdays)
    : s.frequency.label;

/// Linha da estação ativa: "Quinzenal · 3 parâmetros".
String stationSubtitle(TreatmentStation s, int activeParameters) =>
    '${_schedule(s)} · ${parameterCount(activeParameters)}';

/// Linha da estação desativada: "ETA · Todos os dias".
String archivedStationSubtitle(TreatmentStation s) =>
    '${s.context.stationLabel} · ${_schedule(s)}';

/// "ETE · lançamento quinzenal" / "ETA · lançamento diário, segunda a
/// sexta", com "· desativada" quando for o caso.
String stationDescription(TreatmentStation s) {
  final when = s.context == MeasurementContext.water
      ? 'diário, ${weekdaysLabel(s.weekdays).toLowerCase()}'
      : s.frequency.label.toLowerCase();
  return [
    s.context.stationLabel,
    'lançamento $when',
    if (s.isArchived) 'desativada',
  ].join(' · ');
}

/// Número de uma medição de estação: até duas casas e ao menos uma ("6,0",
/// "0,25").
// TODO(RF-AMB-07): duas casas decimais (suposição, C30).
String formatMeasure(double value) {
  final text = formatDecimal(value, decimals: 2);
  return text.endsWith('0') ? text.substring(0, text.length - 1) : text;
}

/// "Limite 6,0 a 8,0", "mg/L · limite mínimo 0,2", "kg · sem limite".
String stationParameterSubtitle(MeasurementParameter p) {
  final limit = switch ((p.limitMin, p.limitMax)) {
    (final min?, final max?) =>
      'limite ${formatMeasure(min)} a ${formatMeasure(max)}',
    (final min?, null) => 'limite mínimo ${formatMeasure(min)}',
    (null, final max?) => 'limite máximo ${formatMeasure(max)}',
    (null, null) => 'sem limite',
  };
  final unit = p.unit;
  return unit == null
      ? limit[0].toUpperCase() + limit.substring(1)
      : '$unit · $limit';
}

/// Subtítulo da faixa de período de uma estação: o dia da semana por extenso
/// na ETA ("quarta-feira"), o intervalo nas demais.
String stationPeriodSubtitle(MeasurementPeriod p) =>
    p.frequency == MeasurementFrequency.daily
    ? weekdayLongLabels[p.start.weekday]!
    : periodRange(p);

/// Linha da estação no módulo: "ETE · quinzenal · 3 parâmetros", "ETA ·
/// segunda a quinta · 3 parâmetros".
String stationRowSubtitle(TreatmentStation s, int activeParameters) {
  final when = s.context == MeasurementContext.water
      ? weekdaysLabel(s.weekdays).toLowerCase()
      : s.frequency.label.toLowerCase();
  return '${s.context.stationLabel} · $when · '
      '${parameterCount(activeParameters)}';
}
