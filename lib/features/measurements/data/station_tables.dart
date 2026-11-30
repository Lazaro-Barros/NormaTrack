import 'package:drift/drift.dart';

import '../../../core/database/converters.dart';
import '../../companies/data/company_tables.dart';

/// Estações de tratamento (ETE e ETA) das empresas (v5, task 017).
@TableIndex.sql(
  'CREATE INDEX treatment_stations_company ON treatment_stations '
  '(company_id, context) WHERE deleted_at IS NULL',
)
@DataClassName('TreatmentStationRow')
class TreatmentStations extends Table with EntityColumns {
  TextColumn get companyId => text().references(Companies, #id)();

  /// Tipo: `MeasurementContext.code` (`effluent` ou `water`).
  TextColumn get context => text()();
  TextColumn get name => text()();

  /// `MeasurementFrequency.code`; os parâmetros da estação repetem.
  TextColumn get frequency => text()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

/// Dias de medição de uma ETA a partir de uma data (uma linha por vigência).
// Uma vigência viva por estação e dia.
@TableIndex.sql(
  'CREATE UNIQUE INDEX treatment_station_schedules_station_start ON '
  'treatment_station_schedules (station_id, start_date) '
  'WHERE deleted_at IS NULL',
)
@DataClassName('TreatmentStationScheduleRow')
class TreatmentStationSchedules extends Table with EntityColumns {
  TextColumn get stationId => text().references(TreatmentStations, #id)();
  TextColumn get startDate => text().map(const DateOnlyConverter())();

  /// `Weekdays.mask`.
  IntColumn get weekdays => integer()();
}
