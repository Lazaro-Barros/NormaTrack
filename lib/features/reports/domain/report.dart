import '../../companies/domain/company.dart';
import '../../measurements/domain/measurement.dart';
import '../../measurements/domain/measurement_context.dart';
import '../../measurements/domain/measurement_parameter.dart';
import '../../measurements/domain/measurement_period.dart';
import '../../measurements/domain/treatment_station.dart';

class ReportRequest {
  ReportRequest({
    required this.companyId,
    required DateTime from,
    required DateTime to,
    required Set<MeasurementContext> contexts,
  }) : from = DateTime(from.year, from.month, from.day),
       to = DateTime(to.year, to.month, to.day),
       contexts = Set.unmodifiable(contexts);

  final String companyId;
  final DateTime from;
  final DateTime to;
  final Set<MeasurementContext> contexts;
}

class ReportRow {
  const ReportRow(this.period, this.parameter, this.measurement, this.station);

  final MeasurementPeriod period;
  final MeasurementParameter parameter;
  final Measurement measurement;
  final TreatmentStation? station;
}

class ReportData {
  ReportData(
    this.company,
    this.request,
    Map<MeasurementContext, List<ReportRow>> rows,
  ) : rows = Map.unmodifiable(
        rows.map(
          (context, rows) =>
              MapEntry(context, List<ReportRow>.unmodifiable(rows)),
        ),
      );

  final Company company;
  final ReportRequest request;
  final Map<MeasurementContext, List<ReportRow>> rows;

  bool get isEmpty => rows.values.every((rows) => rows.isEmpty);
}

abstract interface class ReportShare {
  /// Conclui quando o sistema devolve o controle, inclusive ao cancelar.
  Future<void> share(ReportData report);
}
