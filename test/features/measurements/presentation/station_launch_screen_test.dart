import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/app/widgets/measurement_input_row.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/domain/measurement.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

import '../../../helpers/fake_company_repository.dart';
import '../../../helpers/fake_measurement_repository.dart';
import '../../../helpers/fake_treatment_station_repository.dart';
import '../../../helpers/pump_app.dart';

// `testNow` = terça 29/09/2026: 2ª quinzena de setembro (16 a 30/09).
void main() {
  late FakeCompanyRepository companies;
  late FakeMeasurementRepository measurements;
  late FakeTreatmentStationRepository stations;
  late String companyId;
  const ete = MeasurementContext.effluent;
  const eta = MeasurementContext.water;
  final q2 = DateTime(2026, 9, 16);
  final q1 = DateTime(2026, 9);

  setUp(() async {
    companies = FakeCompanyRepository(now: testNow);
    measurements = FakeMeasurementRepository(
      now: testNow,
      companies: companies,
    );
    stations = FakeTreatmentStationRepository(measurements, now: testNow);
    companyId = (await companies.seed(
      const CompanyInput(
        legalName: 'Indústria Alfa Ltda',
        enabledModules: {ModuleType.environmental},
      ),
    )).id;
  });

  TreatmentStation seedEte() => stations.seed(
    companyId,
    'ETE principal',
    frequency: MeasurementFrequency.biweekly,
  );

  Future<void> pumpLaunch(
    WidgetTester tester,
    TreatmentStation s, {
    DateTime? period,
  }) => pumpApp(
    tester,
    repository: companies,
    stationRepository: stations,
    initialLocation: AppRoutes.stationLaunch(companyId, s.id, period: period),
  );

  Finder valueField(int n) => find.descendant(
    of: find.byWidgetPredicate(
      (w) => w is MeasurementInputRow && w.number == n,
    ),
    matching: find.byType(TextField),
  );

  Future<void> type(WidgetTester tester, int n, String text) async {
    await tester.enterText(valueField(n), text);
    await tester.pump();
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.pumpAndSettle();
  }

  Measurement? savedIn(String id, DateTime start) => measurements.measurements
      .where((m) => m.parameterId == id && m.periodStart == start)
      .firstOrNull;

  bool saveEnabled(WidgetTester tester) =>
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Salvar'))
          .onPressed !=
      null;

  group('ETE quinzenal', () {
    testWidgets('faixa, anterior, duas casas, aviso de faixa e salvar', (
      tester,
    ) async {
      final s = seedEte();
      final ph = measurements.seedPoint(
        companyId,
        'pH',
        context: ete,
        stationId: s.id,
        frequency: MeasurementFrequency.biweekly,
        limitMin: 6,
        limitMax: 8,
        unit: '',
      );
      final vazao = measurements.seedPoint(
        companyId,
        'Vazão',
        context: ete,
        stationId: s.id,
        frequency: MeasurementFrequency.biweekly,
        unit: 'm³/dia',
      );
      measurements.seedMeasurement(ph.id, q1, value: 7.25);
      await pumpLaunch(tester, s);

      expect(find.text('ETE principal'), findsOneWidget);
      expect(find.text('2ª quinzena de setembro'), findsOneWidget);
      expect(find.text('16 a 30/09/2026'), findsOneWidget);
      expect(find.text('Anterior: 7,25'), findsOneWidget);
      expect(find.text('0 de 2'), findsOneWidget);

      await type(tester, 1, '8.35');
      expect(find.text('Acima do limite (8,0)'), findsOneWidget);
      await type(tester, 2, '1310.25');
      expect(find.text('2 de 2'), findsOneWidget);
      // Casa a mais é recusada.
      await type(tester, 2, '1310,255');
      expect(
        tester.widget<TextField>(valueField(2)).controller!.text,
        '1310,25',
      );

      await save(tester);
      expect(find.text('2ª quinzena de setembro salva'), findsOneWidget);
      expect(savedIn(ph.id, q2)!.value, 8.35);
      expect(savedIn(vazao.id, q2)!.value, 1310.25);
      // O valor salvo volta igual (sem arredondar para uma casa).
      expect(tester.widget<TextField>(valueField(1)).controller!.text, '8,35');
      expect(saveEnabled(tester), isFalse);
    });

    testWidgets('próxima desabilitada; anterior e voltar com descartar', (
      tester,
    ) async {
      final s = seedEte();
      measurements.seedPoint(
        companyId,
        'pH',
        context: ete,
        stationId: s.id,
        frequency: MeasurementFrequency.biweekly,
      );
      await pumpLaunch(tester, s);
      final next = tester.widget<IconButton>(
        find.widgetWithIcon(IconButton, Icons.chevron_right),
      );
      expect(next.onPressed, isNull);

      await type(tester, 1, '7');
      await tester.tap(find.byTooltip('Quinzena anterior'));
      await tester.pumpAndSettle();
      expect(find.text('Descartar alterações?'), findsOneWidget);
      expect(
        find.text('O que foi digitado nesta quinzena não foi salvo.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Descartar'));
      await tester.pumpAndSettle();
      expect(find.text('1ª quinzena de setembro'), findsOneWidget);
    });

    testWidgets('sem medição por parâmetro e no período; apagar', (
      tester,
    ) async {
      final s = seedEte();
      final ph = measurements.seedPoint(
        companyId,
        'pH',
        context: ete,
        stationId: s.id,
        frequency: MeasurementFrequency.biweekly,
      );
      measurements.seedPoint(
        companyId,
        'Cal',
        context: ete,
        stationId: s.id,
        frequency: MeasurementFrequency.biweekly,
        unit: 'kg',
      );
      measurements.seedMeasurement(ph.id, q2, value: 7);
      await pumpLaunch(tester, s);
      expect(find.text('Sem medição nesta quinzena'), findsOneWidget);

      await type(tester, 1, '');
      await tester.tap(find.text('Sem medição nesta quinzena'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Fábrica parada');
      await tester.tap(find.text('Aplicar'));
      await tester.pumpAndSettle();
      await save(tester);
      expect(savedIn(ph.id, q2)!.value, isNull);
      expect(savedIn(ph.id, q2)!.note, 'Fábrica parada');
    });

    testWidgets('período pela rota', (tester) async {
      final s = seedEte();
      measurements.seedPoint(
        companyId,
        'pH',
        context: ete,
        stationId: s.id,
        frequency: MeasurementFrequency.biweekly,
      );
      await pumpLaunch(tester, s, period: DateTime(2026, 9, 3));
      expect(find.text('1ª quinzena de setembro'), findsOneWidget);
    });
  });

  group('ETA diária', () {
    // testNow = terça; dias de medição: terça e quarta.
    TreatmentStation seedEta() => stations.seed(
      companyId,
      'SAAE de Jucas',
      context: eta,
      weekdays: Weekdays([2, 3]),
    );

    testWidgets('dia de medição: data, dia da semana e sem aviso', (
      tester,
    ) async {
      final s = seedEta();
      measurements.seedPoint(
        companyId,
        'pH',
        context: eta,
        stationId: s.id,
        frequency: MeasurementFrequency.daily,
      );
      await pumpLaunch(tester, s);
      expect(find.text('29/09/2026'), findsOneWidget);
      expect(find.text('terça-feira'), findsOneWidget);
      expect(find.textContaining('Sem medição prevista'), findsNothing);
    });

    testWidgets('dia sem medição prevista avisa e aceita lançamento', (
      tester,
    ) async {
      final s = seedEta();
      final ph = measurements.seedPoint(
        companyId,
        'pH',
        context: eta,
        stationId: s.id,
        frequency: MeasurementFrequency.daily,
      );
      await pumpLaunch(tester, s);
      await tester.tap(find.byTooltip('Dia anterior')); // segunda 28/09
      await tester.pumpAndSettle();
      expect(find.text('28/09/2026'), findsOneWidget);
      expect(find.text('segunda-feira'), findsOneWidget);
      expect(
        find.textContaining('Sem medição prevista neste dia'),
        findsOneWidget,
      );

      await type(tester, 1, '7,1');
      await save(tester);
      expect(find.text('28/09/2026 salvo'), findsOneWidget);
      expect(savedIn(ph.id, DateTime(2026, 9, 28))!.value, 7.1);
    });
  });

  group('estados', () {
    testWidgets('desativada, inexistente e sem parâmetros', (tester) async {
      final archived = stations.seed(companyId, 'ETE velha', archived: true);
      await pumpLaunch(tester, archived);
      expect(find.text('Estação desativada'), findsOneWidget);
      expect(find.text('Abrir estação'), findsOneWidget);
    });

    testWidgets('inexistente', (tester) async {
      await pumpApp(
        tester,
        repository: companies,
        stationRepository: stations,
        initialLocation: AppRoutes.stationLaunch(companyId, 'nao-existe'),
      );
      expect(find.text('Estação não encontrada'), findsOneWidget);
    });

    testWidgets('sem parâmetros abre a estação; a ação da faixa também', (
      tester,
    ) async {
      final s = seedEte();
      await pumpLaunch(tester, s);
      expect(find.text('Estação sem parâmetros'), findsOneWidget);
      await tester.tap(find.byTooltip('Parâmetros da estação'));
      await tester.pumpAndSettle();
      expect(find.text('Nenhum parâmetro'), findsOneWidget);
    });
  });

  testWidgets('fonte 2× sem estouro', (tester) async {
    final s = seedEte();
    for (final n in ['pH', 'Vazão', 'Cal']) {
      measurements.seedPoint(
        companyId,
        n,
        context: ete,
        stationId: s.id,
        frequency: MeasurementFrequency.biweekly,
        unit: 'm³/dia',
      );
    }
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpLaunch(tester, s);
    expect(tester.takeException(), isNull);
  });
}
