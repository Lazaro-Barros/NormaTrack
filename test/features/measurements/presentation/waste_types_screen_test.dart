import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_parameter.dart';
import 'package:normatrack/features/measurements/domain/waste_class.dart';

import '../../../helpers/fake_company_repository.dart';
import '../../../helpers/fake_measurement_repository.dart';
import '../../../helpers/finders.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late FakeCompanyRepository companies;
  late FakeMeasurementRepository measurements;
  late String companyId;
  const waste = MeasurementContext.waste;

  setUp(() async {
    companies = FakeCompanyRepository(now: testNow);
    measurements = FakeMeasurementRepository(
      now: testNow,
      companies: companies,
    );
    companyId = (await companies.seed(
      const CompanyInput(
        legalName: 'Indústria Alfa Ltda',
        enabledModules: {ModuleType.environmental},
      ),
    )).id;
  });

  MeasurementParameter seed(
    String name,
    WasteClass c, {
    MeasurementFrequency frequency = MeasurementFrequency.weekly,
    bool archived = false,
  }) => measurements.seedPoint(
    companyId,
    name,
    context: waste,
    frequency: frequency,
    wasteClass: c,
    archived: archived,
  );

  Future<void> pumpTypes(WidgetTester tester) => pumpApp(
    tester,
    repository: companies,
    measurementRepository: measurements,
    initialLocation: AppRoutes.wasteTypes(companyId),
  );

  Future<List<MeasurementParameter>> types() => measurements
      .watchParameters(companyId, waste, includeArchived: true)
      .first;

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.pumpAndSettle();
  }

  testWidgets('vazio: cadastra o primeiro com classe e frequência', (
    tester,
  ) async {
    await pumpTypes(tester);
    expect(find.text('Tipos de resíduo'), findsOneWidget);
    expect(find.text('Nenhum tipo de resíduo'), findsOneWidget);
    expect(find.text('Novo tipo'), findsNothing);

    await tester.tap(find.text('Cadastrar tipo'));
    await tester.pumpAndSettle();
    expect(find.text('Novo tipo'), findsOneWidget);
    expect(find.text('Desativar'), findsNothing);
    expect(
      find.text('Classe I são os perigosos; II-A e II-B, os não perigosos.'),
      findsOneWidget,
    );

    await tester.enterText(fieldLabeled('Nome'), 'Entulho');
    await tester.tap(find.text('II-B'));
    await tester.pump();
    expect(find.textContaining('Não perigosos, inertes:'), findsOneWidget);
    await tester.tap(find.text('Mensal'));
    await save(tester);

    expect(find.text('Tipo cadastrado'), findsOneWidget);
    expect(find.text('Classe II-B · não perigosos, inertes'), findsOneWidget);
    expect(find.text('Entulho'), findsOneWidget);
    expect(find.text('Mensal'), findsOneWidget);
    final t = (await types()).single;
    expect(t.wasteClass, WasteClass.classIIB);
    expect(t.frequency, MeasurementFrequency.monthly);
    expect(t.unit, 'kg');
    expect(t.startDate, DateTime(2026, 9, 29));
  });

  testWidgets('sem classe e nome repetido mostram erro sem fechar', (
    tester,
  ) async {
    seed('Papelão', WasteClass.classIIA);
    await pumpTypes(tester);
    await tester.tap(find.text('Novo tipo'));
    await tester.pumpAndSettle();

    await save(tester);
    expect(find.text('Informe o nome'), findsOneWidget);
    expect(find.text('Escolha a classe'), findsOneWidget);

    await tester.enterText(fieldLabeled('Nome'), 'papelao');
    await tester.tap(find.text('I'));
    await save(tester);
    expect(find.text('Escolha a classe'), findsNothing);
    expect(find.text('Já existe um tipo com esse nome'), findsOneWidget);
    expect((await types()).map((t) => t.name), ['Papelão']);
  });

  testWidgets('agrupa por classe na ordem I, II-A, II-B', (tester) async {
    seed(
      'Entulho',
      WasteClass.classIIB,
      frequency: MeasurementFrequency.monthly,
    );
    seed('Papelão', WasteClass.classIIA);
    seed('Óleo usado', WasteClass.classI);
    seed('Lâmpadas', WasteClass.classI, archived: true);
    await pumpTypes(tester);

    final titles = [
      'Classe I · perigosos',
      'Classe II-A · não perigosos, não inertes',
      'Classe II-B · não perigosos, inertes',
      'Desativados',
    ];
    final ys = [for (final t in titles) tester.getTopLeft(find.text(t)).dy];
    expect(ys, [...ys]..sort());
    expect(find.text('Classe I · Semanal'), findsOneWidget);
  });

  testWidgets('editar a classe muda de seção', (tester) async {
    seed('Estopa', WasteClass.classIIA);
    await pumpTypes(tester);
    await tester.tap(find.text('Estopa'));
    await tester.pumpAndSettle();
    expect(find.text('Editar tipo'), findsOneWidget);
    await tester.tap(find.text('I'));
    await save(tester);

    expect(find.text('Tipo atualizado'), findsOneWidget);
    expect(find.text('Classe I · perigosos'), findsOneWidget);
    expect(find.text('Classe II-A · não perigosos, não inertes'), findsNothing);
    expect((await types()).single.wasteClass, WasteClass.classI);
  });

  testWidgets('frequência travada com lançamento', (tester) async {
    final t = seed('Óleo usado', WasteClass.classI);
    measurements.seedMeasurement(
      t.id,
      DateTime(2026, 9, 21),
      value: 10,
      stored: 5,
    );
    await pumpTypes(tester);
    await tester.tap(find.text('Óleo usado'));
    await tester.pumpAndSettle();
    expect(find.text('Não dá para mudar: já há lançamentos.'), findsOneWidget);
    await tester.tap(find.text('Mensal'));
    await save(tester);
    expect((await types()).single.frequency, MeasurementFrequency.weekly);
  });

  testWidgets('desativar, reativar e excluir com confirmação', (tester) async {
    final t = seed('Papelão', WasteClass.classIIA);
    measurements.seedMeasurement(
      t.id,
      DateTime(2026, 9, 21),
      value: 10,
      stored: 5,
    );
    await pumpTypes(tester);

    await tester.tap(find.text('Papelão'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Desativar'));
    await tester.pumpAndSettle();
    expect(find.text('Tipo desativado'), findsOneWidget);
    expect(find.text('Desativados'), findsOneWidget);
    expect(find.text('Classe II-A · Semanal'), findsOneWidget);

    await tester.tap(find.text('Papelão'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reativar'));
    await tester.pumpAndSettle();
    expect(find.text('Desativados'), findsNothing);

    await tester.tap(find.text('Papelão'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Excluir'));
    await tester.pumpAndSettle();
    expect(find.text('Excluir tipo?'), findsOneWidget);
    await tester.tap(find.text('Excluir').last);
    await tester.pumpAndSettle();
    // As SnackBars anteriores ainda estão na fila; confere os dados.
    expect(await types(), isEmpty);
    expect(find.text('Nenhum tipo de resíduo'), findsOneWidget);
    expect(measurements.measurements, isEmpty);
  });

  testWidgets('fonte 2× sem estouro na lista e na sheet', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    seed('Lâmpadas fluorescentes de vapor de mercúrio', WasteClass.classI);
    seed('Antigo', WasteClass.classIIB, archived: true);
    await pumpApp(
      tester,
      repository: companies,
      measurementRepository: measurements,
      initialLocation: AppRoutes.wasteTypes(companyId),
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Novo tipo'));
    await tester.pumpAndSettle();
    await save(tester);
    expect(tester.takeException(), isNull);
  });

  testWidgets('empresa sem o Ambiental: módulo desligado', (tester) async {
    final semAmbiental = (await companies.seed(
      const CompanyInput(legalName: 'Beta', enabledModules: {}),
    )).id;
    await pumpApp(
      tester,
      repository: companies,
      measurementRepository: measurements,
      initialLocation: AppRoutes.wasteTypes(semAmbiental),
    );
    expect(find.text('Módulo desligado'), findsOneWidget);
  });
}
