import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/core/database/app_database.dart';
import 'package:normatrack/features/companies/data/local_company_repository.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/company_repository.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/data/local_measurement_repository.dart';
import 'package:normatrack/features/measurements/data/local_treatment_station_repository.dart';
import 'package:normatrack/features/measurements/domain/measurement.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_parameter.dart';
import 'package:normatrack/features/measurements/domain/measurement_period.dart';
import 'package:normatrack/features/measurements/domain/measurement_repository.dart';
import 'package:normatrack/features/measurements/domain/pending_launch.dart';
import 'package:normatrack/features/measurements/domain/station_validation.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

void main() {
  late AppDatabase db;
  late LocalCompanyRepository companies;
  late LocalMeasurementRepository measurements;
  late LocalTreatmentStationRepository repo;
  late DateTime now;
  late int nextId;

  // Quinta, 26/11/2026.
  final today = DateTime(2026, 11, 26);
  const ete = MeasurementContext.effluent;
  const eta = MeasurementContext.water;
  const weekly = MeasurementFrequency.weekly;
  const daily = MeasurementFrequency.daily;
  final workdays = Weekdays([1, 2, 3, 4, 5]);

  void tick() => now = now.add(const Duration(minutes: 1));

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime.utc(2026, 11, 26, 12);
    nextId = 0;
    DateTime clock() => now;
    String newId() => 'id-${++nextId}';
    companies = LocalCompanyRepository(db, clock: clock, newId: newId);
    measurements = LocalMeasurementRepository(db, clock: clock, newId: newId);
    repo = LocalTreatmentStationRepository(db, clock: clock, newId: newId);
  });

  tearDown(() => db.close());

  Future<String> company(
    String name, {
    Set<ModuleType> modules = const {ModuleType.environmental},
  }) async => (await companies.create(
    CompanyInput(legalName: name, enabledModules: modules),
  )).id;

  TreatmentStationInput eteInput([
    String name = 'ETE principal',
    MeasurementFrequency frequency = weekly,
  ]) => TreatmentStationInput(name: name, frequency: frequency);

  TreatmentStationInput etaInput([
    String name = 'SAAE de Jucás',
    Weekdays weekdays = Weekdays.all,
  ]) => TreatmentStationInput(name: name, frequency: daily, weekdays: weekdays);

  Future<TreatmentStation> createEte(String c, [String name = 'ETE']) =>
      repo.createStation(c, ete, eteInput(name), today: today);

  Future<TreatmentStation> createEta(
    String c, {
    String name = 'ETA',
    DateTime? on,
  }) => repo.createStation(c, eta, etaInput(name), today: on ?? today);

  Future<List<MeasurementParameter>> paramsOf(TreatmentStation s) async => [
    for (final p
        in await measurements
            .watchParameters(s.companyId, s.context, includeArchived: true)
            .first)
      if (p.stationId == s.id) p,
  ];

  Matcher invalid(StationField field, StationFieldErrorType type) => throwsA(
    isA<StationValidationException>().having((e) => e.errors, 'errors', [
      StationFieldError(field, type),
    ]),
  );

  group('createStation', () {
    test('ETE nasce com pH 6 a 8 e Vazão, sem dias', () async {
      final c = await company('Alfa');
      final s = await repo.createStation(
        c,
        ete,
        eteInput('  ETE   principal ', MeasurementFrequency.biweekly),
        today: DateTime(2026, 11, 26, 15),
      );
      expect(s.name, 'ETE principal');
      expect(s.frequency, MeasurementFrequency.biweekly);
      expect(s.schedules, isEmpty);
      expect(s.createdAt, now);
      final params = await paramsOf(s);
      expect(params.map((p) => (p.name, p.unit, p.limitMin, p.limitMax)), [
        ('pH', null, 6.0, 8.0),
        ('Vazão', 'm³/dia', null, null),
      ]);
      expect(params.map((p) => p.position), [0, 1]);
      expect(params.map((p) => p.frequency).toSet(), {
        MeasurementFrequency.biweekly,
      });
      expect(params.map((p) => p.startDate).toSet(), {today});
      expect(await repo.findStation(s.id), s);
    });

    test('ETA nasce com os dias a partir de hoje e três padrões', () async {
      final c = await company('Alfa');
      final s = await repo.createStation(
        c,
        eta,
        etaInput('SAAE', workdays),
        today: today,
      );
      expect(s.schedules, [
        StationSchedule(startDate: today, weekdays: workdays),
      ]);
      expect((await paramsOf(s)).map((p) => p.name), [
        'pH',
        'Cloro',
        'Turbidez',
      ]);
    });

    test('nome repetido só dentro do mesmo tipo', () async {
      final c = await company('Alfa');
      await createEte(c, 'Principal');
      await createEta(c, name: 'Principal');
      await createEte(await company('Beta'), 'Principal');
      await expectLater(
        createEte(c, 'PRINCIPAL'),
        invalid(StationField.name, StationFieldErrorType.duplicate),
      );
    });

    test('inválida não grava estação nem parâmetro', () async {
      final c = await company('Alfa');
      await expectLater(
        repo.createStation(
          c,
          eta,
          etaInput('ETA', Weekdays.none),
          today: today,
        ),
        invalid(StationField.weekdays, StationFieldErrorType.required),
      );
      expect(await repo.watchStations(c).first, isEmpty);
      expect(await measurements.watchParameters(c, eta).first, isEmpty);
    });

    test('contexto sem estação e empresa que não pode', () async {
      final c = await company('Alfa');
      await expectLater(
        repo.createStation(
          c,
          MeasurementContext.noise,
          eteInput(),
          today: today,
        ),
        throwsArgumentError,
      );
      await expectLater(
        createEte('nada'),
        throwsA(isA<CompanyNotFoundException>()),
      );
      await expectLater(
        createEte(await company('Sem módulo', modules: const {})),
        throwsA(isA<MeasurementModuleNotEnabledException>()),
      );
      final archived = await company('Arquivada');
      await companies.archive(archived);
      expect((await createEte(archived)).name, 'ETE');
    });
  });

  group('updateStation', () {
    test('muda o nome; sem mudança não grava', () async {
      final c = await company('Alfa');
      final s = await createEte(c);
      tick();
      final same = await repo.updateStation(s.id, s.toInput(), today: today);
      expect(same.updatedAt, s.updatedAt);
      final renamed = await repo.updateStation(
        s.id,
        eteInput('ETE nova'),
        today: today,
      );
      expect(renamed.name, 'ETE nova');
      expect(renamed.updatedAt, now);
    });

    test('nome de outra estação do tipo é recusado', () async {
      final c = await company('Alfa');
      final s = await createEte(c, 'A');
      await createEte(c, 'B');
      await repo.updateStation(s.id, eteInput('a'), today: today);
      await expectLater(
        repo.updateStation(s.id, eteInput('B'), today: today),
        invalid(StationField.name, StationFieldErrorType.duplicate),
      );
    });

    test('frequência nova vale para os parâmetros', () async {
      final c = await company('Alfa');
      final s = await createEte(c);
      tick();
      final changed = await repo.updateStation(
        s.id,
        eteInput('ETE', MeasurementFrequency.monthly),
        today: today,
      );
      expect(changed.frequency, MeasurementFrequency.monthly);
      final params = await paramsOf(changed);
      expect(params.map((p) => p.frequency).toSet(), {
        MeasurementFrequency.monthly,
      });
      expect(params.map((p) => p.updatedAt).toSet(), {now});
    });

    test('frequência trava com medição e libera sem', () async {
      final c = await company('Alfa');
      final s = await createEte(c);
      final p = (await paramsOf(s)).first;
      final week = MeasurementPeriod.containing(weekly, today);
      await measurements.savePeriod(week, {
        p.id: const MeasurementEntry(value: 7),
      }, today: today);
      final monthly = eteInput('Outro nome', MeasurementFrequency.monthly);
      await expectLater(
        repo.updateStation(s.id, monthly, today: today),
        invalid(StationField.frequency, StationFieldErrorType.locked),
      );
      expect((await repo.findStation(s.id))!.name, 'ETE');
      await measurements.savePeriod(week, {p.id: null}, today: today);
      final changed = await repo.updateStation(s.id, monthly, today: today);
      expect(changed.frequency, MeasurementFrequency.monthly);
    });

    test('dias novos valem a partir de hoje e o passado fica', () async {
      final c = await company('Alfa');
      final monday = DateTime(2026, 11, 16);
      final s = await createEta(c, on: monday);
      tick();
      final changed = await repo.updateStation(
        s.id,
        etaInput('ETA', workdays),
        today: today,
      );
      expect(changed.schedules, [
        StationSchedule(startDate: monday, weekdays: Weekdays.all),
        StationSchedule(startDate: today, weekdays: workdays),
      ]);
      expect(changed.updatedAt, now);

      // Segunda mudança no mesmo dia: atualiza a vigência de hoje.
      final again = await repo.updateStation(
        s.id,
        etaInput('ETA', Weekdays([1])),
        today: today,
      );
      expect(again.schedules.map((v) => (v.startDate, v.weekdays)), [
        (monday, Weekdays.all),
        (today, Weekdays([1])),
      ]);
      expect(await db.select(db.treatmentStationSchedules).get(), hasLength(2));
    });

    test('relógio atrasado: vigências futuras são excluídas', () async {
      final c = await company('Alfa');
      final s = await createEta(c, on: DateTime(2026, 11, 16));
      await repo.updateStation(
        s.id,
        etaInput('ETA', workdays),
        today: DateTime(2026, 12, 10),
      );
      final changed = await repo.updateStation(
        s.id,
        etaInput('ETA', Weekdays([1])),
        today: today,
      );
      expect(changed.schedules.map((v) => v.startDate), [
        DateTime(2026, 11, 16),
        today,
      ]);
      final rows = await db.select(db.treatmentStationSchedules).get();
      expect(rows.where((r) => r.deletedAt != null), hasLength(1));
    });

    test('inexistente ou excluída', () async {
      final c = await company('Alfa');
      final s = await createEte(c);
      await repo.deleteStation(s.id);
      for (final id in ['nada', s.id]) {
        await expectLater(
          repo.updateStation(id, eteInput(), today: today),
          throwsA(isA<StationNotFoundException>()),
        );
      }
    });
  });

  test(
    'arquivar e reativar são idempotentes e não mexem nos parâmetros',
    () async {
      final c = await company('Alfa');
      final s = await createEte(c);
      tick();
      await repo.archiveStation(s.id);
      final archivedAt = (await repo.findStation(s.id))!.archivedAt;
      expect(archivedAt, now);
      tick();
      await repo.archiveStation(s.id);
      expect((await repo.findStation(s.id))!.archivedAt, archivedAt);
      expect(await repo.watchStations(c).first, isEmpty);
      expect(
        await repo.watchStations(c, includeArchived: true).first,
        hasLength(1),
      );
      expect((await paramsOf(s)).where((p) => p.isArchived), isEmpty);
      await repo.unarchiveStation(s.id);
      await repo.unarchiveStation(s.id);
      expect((await repo.findStation(s.id))!.isArchived, isFalse);
      await expectLater(
        repo.archiveStation('nada'),
        throwsA(isA<StationNotFoundException>()),
      );
    },
  );

  test('excluir leva dias, parâmetros e medições', () async {
    final c = await company('Alfa');
    final s = await createEta(c);
    final other = await createEta(c, name: 'Outra');
    final p = (await paramsOf(s)).first;
    await measurements.savePeriod(MeasurementPeriod.containing(daily, today), {
      p.id: const MeasurementEntry(value: 7),
    }, today: today);
    await repo.deleteStation(s.id);

    expect(await repo.findStation(s.id), isNull);
    expect(await paramsOf(s), isEmpty);
    expect(await measurements.watchMeasurements(c, eta).first, isEmpty);
    expect(await paramsOf(other), hasLength(3));
    final schedules = await db.select(db.treatmentStationSchedules).get();
    expect(
      {for (final r in schedules) r.stationId: r.deletedAt != null},
      {s.id: true, other.id: false},
    );
    await expectLater(
      repo.deleteStation(s.id),
      throwsA(isA<StationNotFoundException>()),
    );
  });

  test('watchStations ordena por tipo e nome e reage às mudanças', () async {
    final c = await company('Alfa');
    final emissions = <List<String>>[];
    final sub = repo
        .watchStations(c)
        .listen((list) => emissions.add([for (final s in list) s.name]));
    addTearDown(sub.cancel);
    await pumpEventQueue();
    await createEta(c, name: 'Água');
    await createEte(c, 'ETE B');
    await createEte(c, 'ete a');
    await createEte(await company('Beta'), 'De outra empresa');
    await pumpEventQueue();
    expect(emissions.first, isEmpty);
    expect(emissions.last, ['ete a', 'ETE B', 'Água']);
  });

  group('pendências por estação (task 020)', () {
    Future<List<PendingLaunch>> pending(String c, DateTime on) =>
        measurements.watchPendingLaunches(today: on, companyId: c).first;

    test('ETA só cobra os dias marcados e nomeia a estação', () async {
      final c = await company('Alfa');
      final s = await repo.createStation(
        c,
        eta,
        etaInput('Água', Weekdays([1, 2, 3, 4])),
        today: DateTime(2026, 11, 26),
      );
      // Qui 26/11 a qua 02/12: qui, seg, ter, qua.
      final list = await pending(c, DateTime(2026, 12, 2));
      expect(
        {for (final p in list) p.period.start},
        {
          DateTime(2026, 11, 26),
          DateTime(2026, 11, 30),
          DateTime(2026, 12, 1),
          DateTime(2026, 12, 2),
        },
      );
      expect(list.every((p) => p.stationId == s.id), isTrue);
      expect(list.first.stationName, 'Água');
    });

    test('mudar os dias vale daqui para frente', () async {
      final c = await company('Alfa');
      final s = await repo.createStation(
        c,
        eta,
        etaInput('Água', Weekdays([1, 2, 3, 4, 5])),
        today: DateTime(2026, 11, 20),
      );
      now = DateTime.utc(2026, 11, 28, 12);
      await repo.updateStation(
        s.id,
        etaInput('Água', Weekdays([1, 2, 3, 4])),
        today: DateTime(2026, 11, 28),
      );
      final days = {
        for (final p in await pending(c, DateTime(2026, 12, 8))) p.period.start,
      };
      expect(days, contains(DateTime(2026, 11, 27))); // sexta antes
      expect(days, isNot(contains(DateTime(2026, 12, 4)))); // sexta depois
    });

    test(
      'desativar, reativar e excluir a estação mudam as pendências',
      () async {
        final c = await company('Alfa');
        final s = await createEte(c);
        expect(await pending(c, today), isNotEmpty);
        await repo.archiveStation(s.id);
        expect(await pending(c, today), isEmpty);
        await repo.unarchiveStation(s.id);
        expect(await pending(c, today), isNotEmpty);
        await repo.deleteStation(s.id);
        expect(await pending(c, today), isEmpty);
      },
    );

    test('duas ETEs da mesma empresa geram dois grupos', () async {
      final c = await company('Alfa');
      await createEte(c, 'A');
      await createEte(c, 'B');
      final groups = groupPendingLaunches(await pending(c, today));
      expect(groups.map((g) => g.stationName), ['A', 'B']);
    });

    test('reemite quando os dias mudam', () async {
      final c = await company('Alfa');
      final s = await createEta(c);
      final emissions = <int>[];
      final sub = measurements
          .watchPendingLaunches(today: today, companyId: c)
          .listen((l) => emissions.add(l.length));
      addTearDown(sub.cancel);
      await pumpEventQueue();
      expect(emissions.last, 1);
      tick();
      await repo.updateStation(
        s.id,
        etaInput('ETA', Weekdays([5])),
        today: today,
      );
      await pumpEventQueue();
      expect(emissions.last, 0); // quinta não é mais dia de medição
    });
  });
}
