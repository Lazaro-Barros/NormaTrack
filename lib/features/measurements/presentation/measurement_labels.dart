import '../../../app/formatters/decimal_input_formatter.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/utils/date_format.dart';
import '../domain/measurement.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_parameter.dart';
import '../domain/measurement_period.dart';
import '../domain/pending_launch.dart';
import '../domain/waste_class.dart';

const _months = [
  'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', //
  'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
];

String _capitalized(String s) => s[0].toUpperCase() + s.substring(1);

/// "Semana 48", "Novembro/2026", "1ª quinzena de novembro", "26/11/2026".
String periodTitle(MeasurementPeriod p) => switch (p.frequency) {
  MeasurementFrequency.weekly => 'Semana ${p.isoWeek}',
  MeasurementFrequency.monthly =>
    '${_capitalized(_months[p.start.month - 1])}/${p.start.year}',
  MeasurementFrequency.biweekly =>
    '${p.start.day == 1 ? '1ª' : '2ª'} quinzena de '
        '${_months[p.start.month - 1]}',
  MeasurementFrequency.daily => formatDate(p.start),
};

/// Intervalo do período: "23 a 29/11/2026", "30/11 a 06/12/2026",
/// "28/12/2026 a 03/01/2027". Diária: vazio.
String periodRange(MeasurementPeriod p) {
  if (p.frequency == MeasurementFrequency.daily) return '';
  final (start, end) = (p.start, p.end);
  String two(int n) => n.toString().padLeft(2, '0');
  if (start.year != end.year) {
    return '${formatDate(start)} a ${formatDate(end)}';
  }
  if (start.month != end.month) {
    return '${two(start.day)}/${two(start.month)} a ${formatDate(end)}';
  }
  return '${two(start.day)} a ${formatDate(end)}';
}

/// "Anterior: 61,8" / "Anterior: sem medição"; `null` sem medição anterior.
String? previousLabel(
  Measurement? m, {
  String Function(double) format = formatDecimal,
}) => switch (m) {
  null => null,
  Measurement(:final value?) => 'Anterior: ${format(value)}',
  _ => 'Anterior: sem medição',
};

/// Aviso quando [value] passa dos limites do ponto; `null` dentro deles.
String? limitLabel(
  MeasurementParameter p,
  double? value, {
  String Function(double) format = formatDecimal,
}) {
  if (value == null) return null;
  return switch (p.check(value)) {
    LimitStatus.aboveMax => 'Acima do limite (${format(p.limitMax!)})',
    LimitStatus.belowMin => 'Abaixo do limite (${format(p.limitMin!)})',
    _ => null,
  };
}

/// Situação de um contexto de medição numa [frequency] para a linha do
/// módulo; sem parâmetros ativos, [emptyLabel] sem tom.
({String label, StatusTone? tone}) monitoringStatus(
  List<PendingLaunch> pending,
  int activeCount, {
  required MeasurementFrequency frequency,
  required String emptyLabel,
}) {
  if (activeCount == 0) return (label: emptyLabel, tone: null);
  final overdue = pending.where((p) => p.kind == PendingKind.overdue).length;
  if (overdue > 0) {
    return (label: overdueLabel(frequency, overdue), tone: StatusTone.overdue);
  }
  if (pending.isNotEmpty) return (label: 'A lançar', tone: StatusTone.dueSoon);
  return (label: 'Em dia', tone: StatusTone.ok);
}

/// "1 ponto · semanal" / "4 pontos · semanal".
String pointsSubtitle(int n) => '$n ${n == 1 ? 'ponto' : 'pontos'} · semanal';

/// "Limite 70,0 dB(A)" / "Sem limite".
String pointLimitLabel(MeasurementParameter p) => switch (p.limitMax) {
  final max? => 'Limite ${formatDecimal(max)} ${p.unit ?? ''}'.trim(),
  null => 'Sem limite',
};

/// "1 semana atrasada", "3 quinzenas atrasadas", "2 meses atrasados",
/// "1 dia atrasado".
String overdueLabel(MeasurementFrequency f, int n) {
  final one = n == 1;
  return switch (f) {
    MeasurementFrequency.weekly =>
      one ? '1 semana atrasada' : '$n semanas atrasadas',
    MeasurementFrequency.biweekly =>
      one ? '1 quinzena atrasada' : '$n quinzenas atrasadas',
    MeasurementFrequency.monthly =>
      one ? '1 mês atrasado' : '$n meses atrasados',
    MeasurementFrequency.daily => one ? '1 dia atrasado' : '$n dias atrasados',
  };
}

/// Situação de uma linha de pendência: atrasadas (vermelho) ou "A lançar".
({String label, StatusTone tone}) pendingGroupStatus(PendingGroup g) =>
    g.overdue > 0
    ? (label: overdueLabel(g.frequency, g.overdue), tone: StatusTone.overdue)
    : (label: 'A lançar', tone: StatusTone.dueSoon);

/// "Semana 46 · 09 a 15/11/2026"; diária só a data.
String pendingPeriodLabel(MeasurementPeriod p) {
  final range = periodRange(p);
  return range.isEmpty ? periodTitle(p) : '${periodTitle(p)} · $range';
}

/// "Classe I · perigosos", "Classe II-A · não perigosos, não inertes".
String wasteClassTitle(WasteClass c) =>
    '${c.label} · ${c.description[0].toLowerCase()}${c.description.substring(1)}';

/// "Anterior: 120,0 · 80,0 kg" / "Anterior: sem medição"; `null` sem
/// medição anterior.
String? previousPairLabel(Measurement? m, String unit) => switch (m) {
  null => null,
  Measurement(:final value?, :final stored?) =>
    'Anterior: ${formatDecimal(value)} · ${formatDecimal(stored)} $unit',
  _ => 'Anterior: sem medição',
};

/// "3 tipos · semanal" (com [frequency]) / "1 tipo".
String typesSubtitle(int n, [MeasurementFrequency? frequency]) {
  final count = '$n ${n == 1 ? 'tipo' : 'tipos'}';
  return frequency == null
      ? count
      : '$count · ${frequency.label.toLowerCase()}';
}

/// "Resíduos", ou "Resíduos semanais"/"Resíduos mensais" quando a empresa tem
/// tipos nas duas frequências ([split]).
String wasteRowTitle(MeasurementFrequency f, {required bool split}) {
  if (!split) return 'Resíduos';
  return switch (f) {
    MeasurementFrequency.monthly => 'Resíduos mensais',
    MeasurementFrequency.weekly => 'Resíduos semanais',
    MeasurementFrequency.biweekly => 'Resíduos quinzenais',
    MeasurementFrequency.daily => 'Resíduos diários',
  };
}

/// "Semana 48 salva", "Novembro/2026 salvo", "1ª quinzena de novembro
/// salva", "26/11/2026 salvo".
String periodSavedLabel(MeasurementPeriod p) => switch (p.frequency) {
  MeasurementFrequency.weekly ||
  MeasurementFrequency.biweekly => '${periodTitle(p)} salva',
  MeasurementFrequency.monthly ||
  MeasurementFrequency.daily => '${periodTitle(p)} salvo',
};

/// Período no singular, para "Sem medição nesta semana" etc.
String periodNoun(MeasurementFrequency f) => switch (f) {
  MeasurementFrequency.daily => 'neste dia',
  MeasurementFrequency.weekly => 'nesta semana',
  MeasurementFrequency.biweekly => 'nesta quinzena',
  MeasurementFrequency.monthly => 'neste mês',
};
