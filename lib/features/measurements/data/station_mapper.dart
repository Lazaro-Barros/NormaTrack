import '../../../core/database/app_database.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import '../domain/treatment_station.dart';
import '../domain/weekdays.dart';

TreatmentStation stationFromRow(
  TreatmentStationRow row,
  Iterable<TreatmentStationScheduleRow> schedules,
) => TreatmentStation(
  id: row.id,
  companyId: row.companyId,
  context: MeasurementContext.fromCode(row.context),
  name: row.name,
  frequency: MeasurementFrequency.fromCode(row.frequency),
  schedules: [
    for (final s in schedules)
      StationSchedule(
        startDate: s.startDate,
        weekdays: Weekdays.fromMask(s.weekdays),
      ),
  ],
  archivedAt: row.archivedAt,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);
