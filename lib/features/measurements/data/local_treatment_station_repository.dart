import 'package:collection/collection.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/converters.dart';
import '../../../core/providers.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/search_text.dart';
import '../../companies/domain/company_repository.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_repository.dart';
import '../domain/station_defaults.dart';
import '../domain/station_validation.dart';
import '../domain/treatment_station.dart';
import '../domain/treatment_station_repository.dart';
import '../domain/weekdays.dart';
import 'station_mapper.dart';

/// A UI depende só do tipo [TreatmentStationRepository].
final treatmentStationRepositoryProvider = Provider<TreatmentStationRepository>(
  (ref) => LocalTreatmentStationRepository(
    ref.watch(appDatabaseProvider),
    clock: ref.watch(clockProvider),
    newId: ref.watch(idGeneratorProvider),
  ),
);

class LocalTreatmentStationRepository implements TreatmentStationRepository {
  LocalTreatmentStationRepository(
    this._db, {
    required this._clock,
    required this._newId,
  });

  final AppDatabase _db;
  final Clock _clock;
  final IdGenerator _newId;

  $TreatmentStationsTable get _stations => _db.treatmentStations;
  $TreatmentStationSchedulesTable get _schedules =>
      _db.treatmentStationSchedules;
  $MeasurementParametersTable get _parameters => _db.measurementParameters;
  $MeasurementsTable get _measurements => _db.measurements;

  // Leitura -----------------------------------------------------------------

  @override
  Stream<List<TreatmentStation>> watchStations(
    String companyId, {
    bool includeArchived = false,
  }) => _db
      // O SQL precisa ser único no app (D008).
      .customSelect(
        'SELECT 1 AS stations_changed',
        readsFrom: {_stations, _schedules},
      )
      .watch()
      .asyncMap((_) => _load(companyId, includeArchived))
      .distinct(const ListEquality<TreatmentStation>().equals);

  Future<List<TreatmentStation>> _load(
    String companyId,
    bool includeArchived,
  ) async {
    final rows =
        await (_db.select(_stations)..where((s) {
              var where = s.companyId.equals(companyId) & s.deletedAt.isNull();
              if (!includeArchived) where &= s.archivedAt.isNull();
              return where;
            }))
            .get();
    final schedules = await _schedulesOf([for (final r in rows) r.id]);
    final stations = [
      for (final r in rows) stationFromRow(r, schedules[r.id] ?? const []),
    ];
    final names = {for (final s in stations) s.id: normalizeForSearch(s.name)};
    return stations..sort((a, b) {
      final byType = a.context.index.compareTo(b.context.index);
      if (byType != 0) return byType;
      final byName = names[a.id]!.compareTo(names[b.id]!);
      return byName != 0 ? byName : a.id.compareTo(b.id);
    });
  }

  /// stationId → vigências vivas.
  Future<Map<String, List<TreatmentStationScheduleRow>>> _schedulesOf(
    List<String> stationIds,
  ) async {
    if (stationIds.isEmpty) return const {};
    final rows = await (_db.select(
      _schedules,
    )..where((s) => s.stationId.isIn(stationIds) & s.deletedAt.isNull())).get();
    return rows.groupListsBy((r) => r.stationId);
  }

  @override
  Future<TreatmentStation?> findStation(String id) async {
    final row = await _live(id);
    if (row == null) return null;
    final schedules = await _schedulesOf([id]);
    return stationFromRow(row, schedules[id] ?? const []);
  }

  // Escrita -----------------------------------------------------------------

  @override
  Future<TreatmentStation> createStation(
    String companyId,
    MeasurementContext context,
    TreatmentStationInput input, {
    required DateTime today,
  }) => _db.transaction(() async {
    if (!context.usesStation) {
      throw ArgumentError.value(context, 'context', 'sem estação');
    }
    await _checkCompany(companyId, context);
    final data = await _validated(companyId, context, input);
    final day = DateTime(today.year, today.month, today.day);
    final now = _clock();
    final id = _newId();
    await _db
        .into(_stations)
        .insert(
          TreatmentStationsCompanion.insert(
            id: id,
            createdAt: now,
            updatedAt: now,
            companyId: companyId,
            context: context.code,
            name: data.name,
            frequency: data.frequency.code,
          ),
        );
    if (!data.weekdays.isEmpty) {
      await _insertSchedule(id, day, data.weekdays, now);
    }
    for (final (position, d) in stationDefaults(context).indexed) {
      await _db
          .into(_parameters)
          .insert(
            MeasurementParametersCompanion.insert(
              id: _newId(),
              createdAt: now,
              updatedAt: now,
              companyId: companyId,
              context: context.code,
              name: d.name,
              unit: Value(d.unit),
              frequency: data.frequency.code,
              position: position,
              startDate: day,
              limitMin: Value(d.limitMin),
              limitMax: Value(d.limitMax),
              stationId: Value(id),
            ),
          );
    }
    return (await findStation(id))!;
  });

  @override
  Future<TreatmentStation> updateStation(
    String id,
    TreatmentStationInput input, {
    required DateTime today,
  }) => _db.transaction(() async {
    final current = await findStation(id);
    if (current == null) throw StationNotFoundException(id);
    final data = await _validated(
      current.companyId,
      current.context,
      input,
      exceptId: id,
    );
    if (data == current.toInput()) return current;
    final now = _clock();
    if (data.frequency != current.frequency) {
      await _changeFrequency(id, data.frequency, now);
    }
    if (data.weekdays != current.weekdays) {
      await _changeWeekdays(id, data.weekdays, today, now);
    }
    await (_db.update(_stations)..where((s) => s.id.equals(id))).write(
      TreatmentStationsCompanion(
        name: Value(data.name),
        frequency: Value(data.frequency.code),
        updatedAt: Value(now),
      ),
    );
    return (await findStation(id))!;
  });

  /// Recusada se algum parâmetro da estação já tem medição; senão vale para
  /// todos eles.
  Future<void> _changeFrequency(
    String stationId,
    MeasurementFrequency frequency,
    DateTime now,
  ) async {
    final measured =
        await (_db.select(_measurements).join([
                innerJoin(
                  _parameters,
                  _parameters.id.equalsExp(_measurements.parameterId),
                ),
              ])
              ..where(
                _parameters.stationId.equals(stationId) &
                    _parameters.deletedAt.isNull() &
                    _measurements.deletedAt.isNull(),
              )
              ..limit(1))
            .getSingleOrNull();
    if (measured != null) {
      throw const StationValidationException([
        StationFieldError(StationField.frequency, StationFieldErrorType.locked),
      ]);
    }
    await (_db.update(_parameters)
          ..where((p) => p.stationId.equals(stationId) & p.deletedAt.isNull()))
        .write(
          MeasurementParametersCompanion(
            frequency: Value(frequency.code),
            updatedAt: Value(now),
          ),
        );
  }

  /// Os dias novos valem a partir de [today]; as vigências anteriores não
  /// mudam (C30).
  Future<void> _changeWeekdays(
    String stationId,
    Weekdays weekdays,
    DateTime today,
    DateTime now,
  ) async {
    final day = DateTime(today.year, today.month, today.day);
    final dayText = const DateOnlyConverter().toSql(day);
    // Vigências "no futuro" só existem se o relógio do aparelho voltou.
    await (_db.update(_schedules)..where(
          (s) =>
              s.stationId.equals(stationId) &
              s.deletedAt.isNull() &
              s.startDate.isBiggerThanValue(dayText),
        ))
        .write(
          TreatmentStationSchedulesCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
          ),
        );
    final changed =
        await (_db.update(_schedules)..where(
              (s) =>
                  s.stationId.equals(stationId) &
                  s.deletedAt.isNull() &
                  s.startDate.equalsValue(day),
            ))
            .write(
              TreatmentStationSchedulesCompanion(
                weekdays: Value(weekdays.mask),
                updatedAt: Value(now),
              ),
            );
    if (changed == 0) await _insertSchedule(stationId, day, weekdays, now);
  }

  Future<void> _insertSchedule(
    String stationId,
    DateTime day,
    Weekdays weekdays,
    DateTime now,
  ) => _db
      .into(_schedules)
      .insert(
        TreatmentStationSchedulesCompanion.insert(
          id: _newId(),
          createdAt: now,
          updatedAt: now,
          stationId: stationId,
          startDate: day,
          weekdays: weekdays.mask,
        ),
      );

  @override
  Future<void> archiveStation(String id) => _setArchived(id, archived: true);

  @override
  Future<void> unarchiveStation(String id) => _setArchived(id, archived: false);

  Future<void> _setArchived(String id, {required bool archived}) =>
      _db.transaction(() async {
        final row = await _requireLive(id);
        if ((row.archivedAt != null) == archived) return;
        final now = _clock();
        await (_db.update(_stations)..where((s) => s.id.equals(id))).write(
          TreatmentStationsCompanion(
            archivedAt: Value(archived ? now : null),
            updatedAt: Value(now),
          ),
        );
      });

  @override
  Future<void> deleteStation(String id) => _db.transaction(() async {
    await _requireLive(id);
    final now = _clock();
    final ids = _db.selectOnly(_parameters)
      ..addColumns([_parameters.id])
      ..where(_parameters.stationId.equals(id));
    await (_db.update(
      _measurements,
    )..where((m) => m.parameterId.isInQuery(ids) & m.deletedAt.isNull())).write(
      MeasurementsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
    await (_db.update(
      _parameters,
    )..where((p) => p.stationId.equals(id) & p.deletedAt.isNull())).write(
      MeasurementParametersCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
    await (_db.update(
      _schedules,
    )..where((s) => s.stationId.equals(id) & s.deletedAt.isNull())).write(
      TreatmentStationSchedulesCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
    await (_db.update(_stations)..where((s) => s.id.equals(id))).write(
      TreatmentStationsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
  });

  // Apoio -------------------------------------------------------------------

  Future<TreatmentStationRow?> _live(String id) => (_db.select(
    _stations,
  )..where((s) => s.id.equals(id) & s.deletedAt.isNull())).getSingleOrNull();

  Future<TreatmentStationRow> _requireLive(String id) async =>
      await _live(id) ?? (throw StationNotFoundException(id));

  Future<TreatmentStationInput> _validated(
    String companyId,
    MeasurementContext context,
    TreatmentStationInput input, {
    String? exceptId,
  }) async {
    final data = normalizeStationInput(input);
    final errors = validateStation(data, context);
    if (data.name.isNotEmpty) {
      final key = normalizeForSearch(data.name);
      final siblings =
          await (_db.select(_stations)..where(
                (s) =>
                    s.companyId.equals(companyId) &
                    s.context.equals(context.code) &
                    s.deletedAt.isNull(),
              ))
              .get();
      // TODO(RF-AMB-07): nome único por empresa e tipo (suposição, C30).
      if (siblings.any(
        (s) => s.id != exceptId && normalizeForSearch(s.name) == key,
      )) {
        errors.add(
          const StationFieldError(
            StationField.name,
            StationFieldErrorType.duplicate,
          ),
        );
      }
    }
    if (errors.isNotEmpty) throw StationValidationException(errors);
    return data;
  }

  Future<void> _checkCompany(
    String companyId,
    MeasurementContext context,
  ) async {
    final company =
        await (_db.select(_db.companies)
              ..where((c) => c.id.equals(companyId) & c.deletedAt.isNull()))
            .getSingleOrNull();
    if (company == null) throw CompanyNotFoundException(companyId);
    final module =
        await (_db.select(_db.companyModules)..where(
              (m) =>
                  m.companyId.equals(companyId) &
                  m.moduleType.equals(context.module.code) &
                  m.enabled.equals(true) &
                  m.deletedAt.isNull(),
            ))
            .getSingleOrNull();
    if (module == null) {
      throw MeasurementModuleNotEnabledException(companyId, context.module);
    }
  }
}
