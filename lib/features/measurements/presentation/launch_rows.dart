import 'package:collection/collection.dart';

import '../domain/measurement.dart';
import '../domain/measurement_parameter.dart';
import '../domain/measurement_period.dart';

// Regras compartilhadas pelas telas de lançamento periódico (ruídos e
// resíduos). Funções puras; os testes das telas cobrem.

/// Medição salva de cada parâmetro de [params] no [period].
Map<String, Measurement> savedIn(
  List<Measurement> all,
  List<MeasurementParameter> params,
  MeasurementPeriod period,
) {
  final ids = {for (final p in params) p.id};
  return {
    for (final m in all)
      if (m.periodStart == period.start && ids.contains(m.parameterId))
        m.parameterId: m,
  };
}

/// Parâmetros do período: ativos que já cobravam, mais qualquer parâmetro
/// com medição salva nele.
List<MeasurementParameter> rowsFor(
  List<MeasurementParameter> params,
  Map<String, Measurement> saved,
  MeasurementPeriod period,
) => [
  for (final p in params)
    if ((!p.isArchived && !p.firstPeriod.start.isAfter(period.start)) ||
        saved.containsKey(p.id))
      p,
];

/// Medição mais recente do parâmetro antes do [period].
Measurement? previousMeasurement(
  List<Measurement> all,
  String id,
  MeasurementPeriod period,
) => all
    .where((m) => m.parameterId == id && m.periodStart.isBefore(period.start))
    .sortedBy((m) => m.periodStart)
    .lastOrNull;
