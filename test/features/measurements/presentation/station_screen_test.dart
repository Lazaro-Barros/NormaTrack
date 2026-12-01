import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/app/widgets/app_text_field.dart';
import 'package:normatrack/app/widgets/band_title.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_parameter.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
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
  late TreatmentStation station;
  const ete = MeasurementContext.effluent;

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
    station = stations.seed(companyId, 'ETE principal');
  });

  MeasurementParameter seed(
    String name, {
    String? unit,
    double? min,
    double? max,
    bool archived = false,
  }) => measurements.seedPoint(
    companyId,
    name,
    context: ete,
    stationId: station.id,
    unit: unit,
    limitMin: min,
    limitMax: max,
    archived: archived,
  );

  Future<void> pumpStation(WidgetTester tester, [String? id]) => pumpApp(
    tester,
    repository: companies,
    stationRepository: stations,
    initialLocation: AppRoutes.station(companyId, id ?? station.id),
  );

  Future<List<MeasurementParameter>> params() =>
      measurements.watchParameters(companyId, ete, includeArchived: true).first;

  Future<void> save(WidgetTester tester) async {
    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.tap(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('parâmetros só da estação, ativos e desativados', (tester) async {
    seed('pH', min: 6, max: 8);
    seed('Sulfato', unit: 'kg', archived: true);
    final other = stations.seed(companyId, 'Outra');
    measurements.seedPoint(
      companyId,
      'De outra estação',
      context: ete,
      stationId: other.id,
    );
    await pumpStation(tester);

    expect(find.widgetWithText(BandTitle, 'ETE principal'), findsOneWidget);
    expect(find.text('Parâmetros'), findsOneWidget);
    expect(find.text('ETE · lançamento semanal'), findsOneWidget);
    expect(find.text('Limite 6,0 a 8,0'), findsOneWidget);
    expect(find.text('Desativados'), findsOneWidget);
    expect(find.text('kg · sem limite'), findsOneWidget);
    expect(find.text('De outra estação'), findsNothing);
  });

  testWidgets('sem parâmetros: cadastra um produto químico', (tester) async {
    await pumpStation(tester);
    expect(find.text('Nenhum parâmetro'), findsOneWidget);
    expect(find.text('Novo parâmetro'), findsNothing);

    await tester.tap(find.text('Cadastrar parâmetro'));
    await tester.pumpAndSettle();
    expect(find.text('Novo parâmetro'), findsOneWidget);
    await save(tester);
    expect(find.text('Informe o nome'), findsOneWidget);

    await tester.enterText(fieldLabeled('Nome'), 'Cal');
    await tester.enterText(fieldLabeled('Unidade'), ' kg ');
    await save(tester);

    expect(find.text('Parâmetro cadastrado'), findsOneWidget);
    expect(find.text('kg · sem limite'), findsOneWidget);
    final p = (await params()).single;
    expect((p.name, p.unit, p.stationId), ('Cal', 'kg', station.id));
    expect(p.frequency, MeasurementFrequency.weekly);
    expect(p.startDate, DateTime(2026, 9, 29));
  });

  testWidgets('nome repetido e limites invertidos mantêm a sheet', (
    tester,
  ) async {
    seed('pH');
    await pumpStation(tester);
    await tester.tap(find.text('Novo parâmetro'));
    await tester.pumpAndSettle();
    await tester.enterText(fieldLabeled('Nome'), 'ph');
    await save(tester);
    expect(find.text('Já existe um parâmetro com esse nome'), findsOneWidget);

    await tester.enterText(fieldLabeled('Nome'), 'DQO');
    await tester.enterText(fieldLabeled('Limite mínimo'), '9');
    await tester.enterText(fieldLabeled('Limite máximo'), '6');
    await save(tester);
    expect(find.text('Precisa ser maior ou igual ao mínimo'), findsOneWidget);
    expect(find.text('Já existe um parâmetro com esse nome'), findsNothing);
    expect(await params(), hasLength(1));
  });

  testWidgets('editar mostra os limites e grava com duas casas', (
    tester,
  ) async {
    seed('pH', min: 6, max: 8);
    await pumpStation(tester);
    await tester.tap(find.text('pH'));
    await tester.pumpAndSettle();
    expect(find.text('Editar parâmetro'), findsOneWidget);
    expect(fieldText(tester, fieldLabeled('Limite mínimo')), '6,0');
    expect(fieldText(tester, fieldLabeled('Limite máximo')), '8,0');

    await tester.enterText(fieldLabeled('Limite mínimo'), '6.25');
    await tester.enterText(fieldLabeled('Limite máximo'), '');
    await save(tester);

    expect(find.text('Parâmetro atualizado'), findsOneWidget);
    expect(find.text('Limite mínimo 6,25'), findsOneWidget);
    final p = (await params()).single;
    expect((p.limitMin, p.limitMax), (6.25, null));
  });

  testWidgets('desativar, reativar e excluir o parâmetro', (tester) async {
    final p = seed('Cal', unit: 'kg');
    measurements.seedMeasurement(p.id, DateTime(2026, 9, 21), value: 10);
    await pumpStation(tester);

    await tester.tap(find.text('Cal'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Desativar'));
    expect(find.text('Parâmetro desativado'), findsOneWidget);
    expect(find.text('Desativados'), findsOneWidget);
    expect(find.text('Parâmetros'), findsNothing);

    await tester.tap(find.text('Cal'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Reativar'));
    expect(find.text('Desativados'), findsNothing);

    await tester.tap(find.text('Cal'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Excluir'));
    expect(find.text('Excluir parâmetro?'), findsOneWidget);
    await tester.tap(find.text('Excluir').last);
    await tester.pumpAndSettle();
    expect(await params(), isEmpty);
    expect(measurements.measurements, isEmpty);
    expect(find.text('Nenhum parâmetro'), findsOneWidget);
  });

  Future<void> editStation(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Editar estação'));
    await tester.pumpAndSettle();
    expect(find.text('Editar estação'), findsOneWidget);
  }

  testWidgets('editar a ETE: tipo fixo, nome e frequência', (tester) async {
    seed('pH');
    await pumpStation(tester);
    await editStation(tester);
    expect(find.text('Tratamento de efluentes.'), findsOneWidget);
    // Tocar em ETA não muda o tipo.
    await tester.tap(find.text('ETA'));
    await tester.pump();
    expect(find.byType(FilterChip), findsNothing);

    await tester.enterText(fieldLabeled('Nome'), 'ETE nova');
    await tester.tap(find.text('Mensal'));
    await save(tester);

    expect(find.text('Estação atualizada'), findsOneWidget);
    expect(find.widgetWithText(BandTitle, 'ETE nova'), findsOneWidget);
    expect(find.text('ETE · lançamento mensal'), findsOneWidget);
    expect((await params()).single.frequency, MeasurementFrequency.monthly);
  });

  testWidgets('frequência travada com lançamento', (tester) async {
    final p = seed('pH');
    measurements.seedMeasurement(p.id, DateTime(2026, 9, 21), value: 7);
    await pumpStation(tester);
    await editStation(tester);
    expect(find.text('Não dá para mudar: já há lançamentos.'), findsOneWidget);
    await tester.tap(find.text('Mensal'));
    await save(tester);
    expect(stations.all.single.frequency, MeasurementFrequency.weekly);
  });

  testWidgets('editar a ETA: os dias mudam a partir de hoje', (tester) async {
    final eta = stations.seed(
      companyId,
      'ETA',
      context: MeasurementContext.water,
    );
    await pumpStation(tester, eta.id);
    await editStation(tester);
    expect(find.text('A mudança vale a partir de hoje.'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilterChip, 'Dom'));
    await tester.pump();
    await save(tester);

    expect(
      find.text('ETA · lançamento diário, segunda a sábado'),
      findsNothing,
      reason: 'sem parâmetros, a tela mostra o vazio',
    );
    final changed = (await stations.findStation(eta.id))!;
    expect(changed.schedules.map((s) => (s.startDate, s.weekdays)), [
      (DateTime(2026, 9, 1), Weekdays.all),
      (DateTime(2026, 9, 29), Weekdays([1, 2, 3, 4, 5, 6])),
    ]);
  });

  testWidgets('desativar e reativar a estação', (tester) async {
    seed('pH');
    await pumpStation(tester);
    await editStation(tester);
    await tapVisible(tester, find.text('Desativar'));
    expect(find.text('Estação desativada'), findsOneWidget);
    expect(find.text('ETE · lançamento semanal · desativada'), findsOneWidget);

    await editStation(tester);
    await tapVisible(tester, find.text('Reativar'));
    expect(find.text('ETE · lançamento semanal'), findsOneWidget);
  });

  testWidgets('excluir a estação pede confirmação e volta à lista', (
    tester,
  ) async {
    seed('pH');
    await pumpStation(tester);
    await editStation(tester);
    await tapVisible(tester, find.text('Excluir'));
    expect(find.text('Excluir estação?'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(stations.all, hasLength(1));

    await editStation(tester);
    await tapVisible(tester, find.text('Excluir'));
    await tester.tap(find.text('Excluir').last);
    await tester.pumpAndSettle();
    expect(find.text('Estação excluída'), findsOneWidget);
    expect(find.widgetWithText(BandTitle, 'ETE e ETA'), findsOneWidget);
    expect(stations.all, isEmpty);
    expect(await params(), isEmpty);
  });

  testWidgets('estação inexistente ou de outra empresa', (tester) async {
    final other = (await companies.seed(
      const CompanyInput(
        legalName: 'Beta',
        enabledModules: {ModuleType.environmental},
      ),
    )).id;
    final foreign = stations.seed(other, 'ETE da Beta');
    await pumpStation(tester, foreign.id);
    expect(find.text('Estação não encontrada'), findsOneWidget);
    await tester.tap(find.text('Voltar'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(BandTitle, 'ETE e ETA'), findsOneWidget);
  });

  testWidgets('fonte 2× sem estouro na tela e nas sheets', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    seed(
      'Polímero catiônico para desidratação de lodo',
      unit: 'kg por tratamento',
      min: 0.25,
      max: 1500,
    );
    seed('Antigo', archived: true);
    await pumpStation(tester);
    expect(tester.takeException(), isNull);
    await editStation(tester);
    expect(tester.takeException(), isNull);
    // A sheet ocupa a tela toda: fecha com o voltar do Android.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Novo parâmetro'));
    await tester.pumpAndSettle();
    await save(tester);
    expect(tester.takeException(), isNull);
    expect(find.byType(AppTextField), findsNWidgets(4));
  });
}
