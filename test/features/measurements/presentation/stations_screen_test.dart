import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/app/widgets/band_title.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

import '../../../helpers/fake_company_repository.dart';
import '../../../helpers/fake_measurement_repository.dart';
import '../../../helpers/fake_treatment_station_repository.dart';
import '../../../helpers/finders.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late FakeCompanyRepository companies;
  late FakeMeasurementRepository measurements;
  late FakeTreatmentStationRepository stations;
  late String companyId;
  const ete = MeasurementContext.effluent;
  const eta = MeasurementContext.water;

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

  Future<void> pumpStations(WidgetTester tester) => pumpApp(
    tester,
    repository: companies,
    stationRepository: stations,
    initialLocation: AppRoutes.stations(companyId),
  );

  Future<void> save(WidgetTester tester) async {
    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.tap(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.pumpAndSettle();
  }

  testWidgets('vazio: cadastra uma ETE e abre a estação com os padrões', (
    tester,
  ) async {
    await pumpStations(tester);
    expect(find.text('Nenhuma estação cadastrada'), findsOneWidget);
    expect(find.text('Nova estação'), findsNothing);

    await tester.tap(find.text('Cadastrar estação'));
    await tester.pumpAndSettle();
    expect(find.text('Nova estação'), findsOneWidget);
    expect(
      find.text('ETE trata o que sai da fábrica; ETA, a água que entra.'),
      findsOneWidget,
    );
    expect(find.text('Frequência'), findsNothing);
    expect(find.text('Desativar'), findsNothing);

    await tester.tap(find.text('ETE'));
    await tester.pump();
    expect(
      find.text('Tratamento de efluentes. Já vem com pH (6 a 8) e Vazão.'),
      findsOneWidget,
    );
    expect(find.byType(FilterChip), findsNothing);
    await tester.enterText(fieldLabeled('Nome'), 'ETE principal');
    await tester.tap(find.text('Quinzenal'));
    await save(tester);

    expect(find.text('Estação cadastrada'), findsOneWidget);
    expect(find.widgetWithText(BandTitle, 'ETE principal'), findsOneWidget);
    expect(find.text('ETE · lançamento quinzenal'), findsOneWidget);
    expect(find.text('Limite 6,0 a 8,0'), findsOneWidget);
    expect(find.text('m³/dia · sem limite'), findsOneWidget);
    final s = stations.all.single;
    expect((s.context, s.frequency), (ete, MeasurementFrequency.biweekly));

    await tester.tap(find.byTooltip('Voltar'));
    await tester.pumpAndSettle();
    expect(find.text('Quinzenal · 2 parâmetros'), findsOneWidget);
  });

  testWidgets('ETA: dias de medição escolhidos', (tester) async {
    await pumpStations(tester);
    await tester.tap(find.text('Cadastrar estação'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ETA'));
    await tester.pump();
    expect(
      find.text('Nos dias não marcados o app não cobra lançamento.'),
      findsOneWidget,
    );
    expect(find.text('Frequência'), findsNothing);
    // Nasce com os sete dias marcados.
    expect(
      tester
          .widgetList<FilterChip>(find.byType(FilterChip))
          .where((c) => c.selected),
      hasLength(7),
    );
    await tester.enterText(fieldLabeled('Nome'), 'SAAE de Jucás');
    for (final d in ['Sáb', 'Dom']) {
      await tester.tap(find.widgetWithText(FilterChip, d));
      await tester.pump();
    }
    await save(tester);

    expect(
      find.text('ETA · lançamento diário, segunda a sexta'),
      findsOneWidget,
    );
    expect(find.text('Turbidez'), findsOneWidget);
    final s = stations.all.single;
    expect(s.frequency, MeasurementFrequency.daily);
    expect(s.weekdays, Weekdays([1, 2, 3, 4, 5]));
    expect(s.schedules.single.startDate, DateTime(2026, 9, 29));
  });

  testWidgets('erros: sem tipo, sem nome, sem dias e nome repetido', (
    tester,
  ) async {
    stations.seed(companyId, 'SAAE', context: eta);
    await pumpStations(tester);
    await tester.tap(find.text('Nova estação'));
    await tester.pumpAndSettle();

    await save(tester);
    expect(find.text('Escolha o tipo'), findsOneWidget);
    expect(find.text('Informe o nome'), findsOneWidget);

    await tester.tap(find.text('ETA').last);
    await tester.pump();
    await tester.enterText(fieldLabeled('Nome'), 'saae');
    for (final d in ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom']) {
      await tester.tap(find.widgetWithText(FilterChip, d));
      await tester.pump();
    }
    await save(tester);
    expect(find.text('Marque pelo menos um dia'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, 'Seg'));
    await tester.pump();
    expect(find.text('Marque pelo menos um dia'), findsNothing);
    await save(tester);
    expect(find.text('Já existe uma ETA com esse nome'), findsOneWidget);
    expect(stations.all, hasLength(1));
  });

  testWidgets('ETE antes de ETA, desativadas no fim, com parâmetros ativos', (
    tester,
  ) async {
    final principal = stations.seed(companyId, 'ETE principal');
    for (final (name, archived) in [('pH', false), ('Vazão', true)]) {
      measurements.seedPoint(
        companyId,
        name,
        context: ete,
        stationId: principal.id,
        archived: archived,
      );
    }
    stations
      ..seed(
        companyId,
        'ETA do poço',
        context: eta,
        weekdays: Weekdays([1, 2, 3, 4, 5]),
      )
      ..seed(companyId, 'ETA antiga', context: eta, archived: true);
    await pumpStations(tester);

    final titles = ['ETE · efluentes', 'ETA · água', 'Desativadas'];
    final ys = [for (final t in titles) tester.getTopLeft(find.text(t)).dy];
    expect(ys, [...ys]..sort());
    expect(find.text('Semanal · 1 parâmetro'), findsOneWidget);
    expect(find.text('Segunda a sexta · Nenhum parâmetro'), findsOneWidget);
    expect(find.text('ETA · Todos os dias'), findsOneWidget);

    await tester.tap(find.text('ETA do poço'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(BandTitle, 'ETA do poço'), findsOneWidget);
  });

  testWidgets('seção sem estação ativa não aparece', (tester) async {
    stations.seed(companyId, 'ETE principal');
    await pumpStations(tester);
    expect(find.text('ETA · água'), findsNothing);
    expect(find.text('Desativadas'), findsNothing);
  });

  testWidgets('fonte 2× sem estouro na lista e na sheet', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    stations.seed(companyId, 'Estação de tratamento de efluentes industriais');
    stations.seed(
      companyId,
      'Sistema municipal de abastecimento',
      context: eta,
      weekdays: Weekdays([1, 3, 5, 7]),
    );
    await pumpStations(tester);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Nova estação'));
    await tester.pumpAndSettle();
    await save(tester);
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('ETE').last);
    await tester.tap(find.text('ETE').last);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('ETA').last);
    await tester.tap(find.text('ETA').last);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('empresa sem o Ambiental: módulo desligado', (tester) async {
    final other = (await companies.seed(
      const CompanyInput(legalName: 'Beta', enabledModules: {}),
    )).id;
    await pumpApp(
      tester,
      repository: companies,
      stationRepository: stations,
      initialLocation: AppRoutes.stations(other),
    );
    expect(find.text('Módulo desligado'), findsOneWidget);
  });
}
