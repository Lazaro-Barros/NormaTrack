import '../../companies/domain/company_repository.dart';
import '../../companies/domain/module_type.dart';
import '../../measurements/domain/measurement_context.dart';
import '../../measurements/domain/measurement_period.dart';
import '../../measurements/domain/measurement_repository.dart';
import '../../measurements/domain/treatment_station_repository.dart';
import 'report.dart';

enum ReportLoadError implements Exception {
  invalidInterval,
  noContents,
  companyUnavailable,
  missingReference,
}

class LoadReport {
  const LoadReport(this._companies, this._measurements, this._stations);

  final CompanyRepository _companies;
  final MeasurementRepository _measurements;
  final TreatmentStationRepository _stations;

  Future<ReportData> call(ReportRequest request) async {
    if (request.from.isAfter(request.to)) throw ReportLoadError.invalidInterval;
    if (request.contexts.isEmpty) throw ReportLoadError.noContents;

    final company = await _companies.findById(request.companyId);
    if (company == null || !company.hasModule(ModuleType.environmental)) {
      throw ReportLoadError.companyUnavailable;
    }

    final stations = request.contexts.any((context) => context.usesStation)
        ? await _stations.watchStations(company.id, includeArchived: true).first
        : const [];
    final stationById = {for (final station in stations) station.id: station};
    final results = <MeasurementContext, List<ReportRow>>{};
    for (final context in MeasurementContext.values.where(
      request.contexts.contains,
    )) {
      final parameters = await _measurements
          .watchParameters(company.id, context, includeArchived: true)
          .first;
      final parameterById = {
        for (final parameter in parameters) parameter.id: parameter,
      };
      final measurements = await _measurements
          .watchMeasurements(
            company.id,
            context,
            from: request.from,
            to: request.to,
          )
          .first;
      final rows = <ReportRow>[];
      for (final measurement in measurements) {
        final parameter = parameterById[measurement.parameterId];
        if (parameter == null) throw ReportLoadError.missingReference;
        final period = MeasurementPeriod.containing(
          parameter.frequency,
          measurement.periodStart,
        );
        if (period.end.isAfter(request.to)) continue;
        final station = stationById[parameter.stationId];
        if (context.usesStation && station == null) {
          throw ReportLoadError.missingReference;
        }
        rows.add(ReportRow(period, parameter, measurement, station));
      }
      rows.sort(_compareRows);
      results[context] = rows;
    }
    return ReportData(company, request, results);
  }

  static int _compareRows(ReportRow a, ReportRow b) {
    var order = a.period.start.compareTo(b.period.start);
    if (order != 0) return order;
    order = a.period.end.compareTo(b.period.end);
    if (order != 0) return order;
    order = (a.station?.name ?? '').compareTo(b.station?.name ?? '');
    if (order != 0) return order;
    order = a.parameter.position.compareTo(b.parameter.position);
    if (order != 0) return order;
    return a.measurement.id.compareTo(b.measurement.id);
  }
}
