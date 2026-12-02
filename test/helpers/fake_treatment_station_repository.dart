import 'dart:async';

import 'package:normatrack/core/utils/search_text.dart';
import 'package:normatrack/features/companies/domain/company_repository.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_repository.dart';
import 'package:normatrack/features/measurements/domain/station_defaults.dart';
import 'package:normatrack/features/measurements/domain/station_validation.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
import 'package:normatrack/features/measurements/domain/treatment_station_repository.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

import 'fake_measurement_repository.dart';

/// Repositório de estações em memória para testes de widget. Os parâmetros
/// ficam no [measurements], como no banco.
class FakeTreatmentStationRepository implements TreatmentStationRepository {
  FakeTreatmentStationRepository(this.measurements, {DateTime? now})
    : _now = now ?? DateTime.utc(2026, 9, 29, 12) {
    measurements.stationById = (id) => _stations[id];
    measurements.allStations = () => _stations.values;
  }

  final FakeMeasurementRepository measurements;
  final DateTime _now;
  final _stations = <String, TreatmentStation>{};
  final _changes = StreamController<void>.broadcast();
  var _nextId = 1;

  /// Estações não excluídas.
  List<TreatmentStation> get all => _stations.values.toList();

  /// Cria a estação sem validar e **sem** parâmetros padrão (dados de partida
  /// dos testes).
  TreatmentStation seed(
    String companyId,
    String name, {
    MeasurementContext context = MeasurementContext.effluent,
    Weekdays weekdays = Weekdays.all,
    bool archived = false,
    MeasurementFrequency? frequency,
  }) {
    final id = 's${_nextId++}';
    final daily = context == MeasurementContext.water;
    _stations[id] = TreatmentStation(
      id: id,
      companyId: companyId,
      context: context,
      name: name,
      frequency: frequency ?? context.frequencies.first,
      schedules: [
        if (daily)
          StationSchedule(startDate: DateTime(2026, 9, 1), weekdays: weekdays),
      ],
      archivedAt: archived ? _now : null,
      createdAt: _now,
      updatedAt: _now,
    );
    _notify();
    return _stations[id]!;
  }

  @override
  Stream<List<TreatmentStation>> watchStations(
    String companyId, {
    bool includeArchived = false,
  }) {
    List<TreatmentStation> load() =>
        [
          for (final s in _stations.values)
            if (s.companyId == companyId && (includeArchived || !s.isArchived))
              s,
        ]..sort((a, b) {
          final byType = a.context.index.compareTo(b.context.index);
          return byType != 0
              ? byType
              : normalizeForSearch(a.name)
                    .compareTo(normalizeForSearch(b.name));
        });

    late StreamController<List<TreatmentStation>> controller;
    StreamSubscription<void>? sub;
    controller = StreamController(
      onListen: () {
        controller.add(load());
        sub = _changes.stream.listen((_) => controller.add(load()));
      },
      onCancel: () {
        sub?.cancel();
      },
    );
    return controller.stream;
  }

  @override
  Future<TreatmentStation?> findStation(String id) async => _stations[id];

  @override
  Future<TreatmentStation> createStation(
    String companyId,
    MeasurementContext context,
    TreatmentStationInput input, {
    required DateTime today,
  }) async {
    final companies = measurements.companies;
    if (companies != null) {
      final company = await companies.findById(companyId);
      if (company == null) throw CompanyNotFoundException(companyId);
    }
    final data = _validated(companyId, context, input);
    final id = 's${_nextId++}';
    _stations[id] = TreatmentStation(
      id: id,
      companyId: companyId,
      context: context,
      name: data.name,
      frequency: data.frequency,
      schedules: [
        if (!data.weekdays.isEmpty)
          StationSchedule(startDate: today, weekdays: data.weekdays),
      ],
      createdAt: _now,
      updatedAt: _now,
    );
    for (final d in stationDefaults(context)) {
      measurements.seedPoint(
        companyId,
        d.name,
        context: context,
        frequency: data.frequency,
        stationId: id,
        unit: d.unit,
        limitMin: d.limitMin,
        limitMax: d.limitMax,
        startDate: today,
      );
    }
    _notify();
    return _stations[id]!;
  }

  @override
  Future<TreatmentStation> updateStation(
    String id,
    TreatmentStationInput input, {
    required DateTime today,
  }) async {
    final current = _require(id);
    final data = _validated(
      current.companyId,
      current.context,
      input,
      exceptId: id,
    );
    if (data.frequency != current.frequency) {
      if (measurements.stationHasMeasurements(id)) {
        throw const StationValidationException([
          StationFieldError(
            StationField.frequency,
            StationFieldErrorType.locked,
          ),
        ]);
      }
      measurements.changeStationFrequency(id, data.frequency);
    }
    _stations[id] = _copy(
      current,
      name: data.name,
      input: data,
      schedules: data.weekdays == current.weekdays
          ? current.schedules
          : [
              ...current.schedules.where((s) => s.startDate.isBefore(today)),
              StationSchedule(startDate: today, weekdays: data.weekdays),
            ],
    );
    _notify();
    return _stations[id]!;
  }

  @override
  Future<void> archiveStation(String id) async {
    final s = _require(id);
    if (!s.isArchived) _stations[id] = _copy(s, archivedAt: _now);
    _notify();
  }

  @override
  Future<void> unarchiveStation(String id) async {
    final s = _require(id);
    if (s.isArchived) _stations[id] = _copy(s, unarchive: true);
    _notify();
  }

  @override
  Future<void> deleteStation(String id) async {
    _require(id);
    _stations.remove(id);
    measurements.deleteStationParameters(id);
    _notify();
  }

  TreatmentStation _require(String id) =>
      _stations[id] ?? (throw StationNotFoundException(id));

  TreatmentStationInput _validated(
    String companyId,
    MeasurementContext context,
    TreatmentStationInput input, {
    String? exceptId,
  }) {
    final data = normalizeStationInput(input);
    final errors = validateStation(data, context);
    final key = normalizeForSearch(data.name);
    if (data.name.isNotEmpty &&
        _stations.values.any(
          (s) =>
              s.companyId == companyId &&
              s.context == context &&
              s.id != exceptId &&
              normalizeForSearch(s.name) == key,
        )) {
      errors.add(
        const StationFieldError(
          StationField.name,
          StationFieldErrorType.duplicate,
        ),
      );
    }
    if (errors.isNotEmpty) throw StationValidationException(errors);
    return data;
  }

  TreatmentStation _copy(
    TreatmentStation s, {
    String? name,
    TreatmentStationInput? input,
    List<StationSchedule>? schedules,
    DateTime? archivedAt,
    bool unarchive = false,
  }) => TreatmentStation(
    id: s.id,
    companyId: s.companyId,
    context: s.context,
    name: name ?? s.name,
    frequency: input?.frequency ?? s.frequency,
    schedules: schedules ?? s.schedules,
    archivedAt: unarchive ? null : (archivedAt ?? s.archivedAt),
    createdAt: s.createdAt,
    updatedAt: _now,
  );

  void _notify() {
    _changes.add(null);
    measurements.notifyChanged();
  }
}
