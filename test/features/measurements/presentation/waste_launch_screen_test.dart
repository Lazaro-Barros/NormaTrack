import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/app/widgets/measurement_pair_input_row.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/domain/measurement.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_parameter.dart';
import 'package:normatrack/features/measurements/domain/waste_class.dart';

import '../../../helpers/fake_company_repository.dart';
import '../../../helpers/fake_measurement_repository.dart';
import '../../../helpers/pump_app.dart';

// `testNow` = terça 29/09/2026 → semana 40 (28/09 a 04/10/2026), setembro.
void main() {
  late FakeCompanyRepository companies;
  late FakeMeasurementRepository measurements;
  late String companyId;
  final w39 = DateTime(2026, 9, 21);
  final w40 = DateTime(2026, 9, 28);
  const monthly = MeasurementFrequency.monthly;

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
    DateTime? start,
    bool archived = false,
  }) => measurements.seedPoint(
    companyId,
    name,
    context: MeasurementContext.waste,
    frequency: frequency,
    wasteClass: c,
    startDate: start ?? DateTime(2026, 9, 1),
    archived: archived,
  );

  Future<void> pumpLaunch(
    WidgetTester tester, {
    MeasurementFrequency frequency = MeasurementFrequency.weekly,
    DateTime? period,
  }) => pumpApp(
    tester,
    repository: companies,
    measurementRepository: measurements,
    initialLocation: AppRoutes.waste(
      companyId,
      frequency: frequency,
      period: period,
    ),
  );

  Finder row(String name) => find.byWidgetPredicate(
    (w) => w is MeasurementPairInputRow && w.name == name,
  );
  Finder field(String name, {bool stored = false}) {
    final fields = find.descendant(
      of: row(name),
      matching: find.byType(TextField),
    );
    return stored ? fields.last : fields.first;
  }

  Future<void> type(
    WidgetTester tester,
    String name,
    String generated,
    String stored,
  ) async {
    await tester.enterText(field(name), generated);
    await tester.enterText(field(name, stored: true), stored);
    await tester.pump();
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.pumpAndSettle();
  }

  Measurement? savedIn(String id, DateTime start) => measurements.measurements
      .where((m) => m.parameterId == id && m.periodStart == start)
      .firstOrNull;

  testWidgets('um card por classe com "n de m"; anterior; salvar', (
    tester,
  ) async {
    final oleo = seed('Óleo usado', WasteClass.classI);
    final papelao = seed('Papelão', WasteClass.classIIA);
    seed('Entulho', WasteClass.classIIB, frequency: monthly);
    measurements.seedMeasurement(oleo.id, w39, value: 120, stored: 80);
    await pumpLaunch(tester);

    expect(find.text('Resíduos'), findsOneWidget);
    expect(find.text('Semana 40'), findsOneWidget);
    expect(find.text('Classe I · perigosos'), findsOneWidget);
    expect(
      find.text('Classe II-A · não perigosos, não inertes'),
      findsOneWidget,
    );
    // Entulho é mensal: não entra na semana.
    expect(find.text('Classe II-B · não perigosos, inertes'), findsNothing);
    expect(find.text('Entulho'), findsNothing);
    expect(find.text('Anterior: 120,0 · 80,0 kg'), findsOneWidget);
    expect(find.text('0 de 1'), findsNWidgets(2));

    await type(tester, 'Óleo usado', '115', '95,5');
    expect(find.text('1 de 1'), findsOneWidget);
    await save(tester);

    expect(find.text('Semana 40 salva'), findsOneWidget);
    final m = savedIn(oleo.id, w40)!;
    expect((m.value, m.stored), (115.0, 95.5));
    expect(savedIn(papelao.id, w40), isNull);
  });

  testWidgets('só um dos dois campos: "Informe a quantidade" e nada salvo', (
    tester,
  ) async {
    final papelao = seed('Papelão', WasteClass.classIIA);
    await pumpLaunch(tester);
    await tester.enterText(field('Papelão'), '310');
    await tester.pump();
    await save(tester);

    expect(find.text('Informe a quantidade'), findsOneWidget);
    expect(measurements.saved, isEmpty);
    expect(savedIn(papelao.id, w40), isNull);

    await tester.enterText(field('Papelão', stored: true), '0');
    await tester.pump();
    expect(find.text('Informe a quantidade'), findsNothing);
    await save(tester);
    expect(
      (savedIn(papelao.id, w40)!.value, savedIn(papelao.id, w40)!.stored),
      (310.0, 0.0),
    );
  });

  testWidgets('sem medição neste tipo, com motivo, e Desfazer', (tester) async {
    final oleo = seed('Óleo usado', WasteClass.classI);
    await pumpLaunch(tester);
    await tester.tap(find.byTooltip('Mais opções'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sem medição neste tipo'));
    await tester.pumpAndSettle();
    expect(find.text('Sem medição neste tipo'), findsOneWidget); // sheet
    await tester.enterText(find.byType(TextField).last, 'Nada gerado');
    await tester.tap(find.widgetWithText(FilledButton, 'Aplicar'));
    await tester.pumpAndSettle();

    expect(find.text('Sem medição: Nada gerado'), findsOneWidget);
    await tester.tap(find.text('Desfazer'));
    await tester.pump();
    expect(find.text('Sem medição: Nada gerado'), findsNothing);

    await tester.tap(find.byTooltip('Mais opções'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sem medição neste tipo'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Nada gerado');
    await tester.tap(find.widgetWithText(FilledButton, 'Aplicar'));
    await tester.pumpAndSettle();
    await save(tester);
    final m = savedIn(oleo.id, w40)!;
    expect((m.value, m.stored, m.note), (null, null, 'Nada gerado'));
  });

  testWidgets('sem medição nesta semana só nos tipos vazios', (tester) async {
    final oleo = seed('Óleo usado', WasteClass.classI);
    final papelao = seed('Papelão', WasteClass.classIIA);
    final restos = seed('Restos', WasteClass.classIIA);
    await pumpLaunch(tester);
    await type(tester, 'Óleo usado', '10', '5');
    // Só um campo: não é vazio, fica de fora do motivo.
    await tester.enterText(field('Restos'), '3');
    await tester.pump();

    // O botão fica no fim da lista, abaixo dos cards.
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sem medição nesta semana'));
    await tester.pumpAndSettle();
    expect(
      find.text('O motivo vale para os tipos ainda sem quantidade.'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField).last, 'Fábrica parada');
    await tester.tap(find.widgetWithText(FilledButton, 'Aplicar'));
    await tester.pumpAndSettle();

    expect(find.text('Sem medição: Fábrica parada'), findsOneWidget);
    await tester.enterText(field('Restos', stored: true), '1');
    await tester.pump();
    await save(tester);
    expect(savedIn(oleo.id, w40)!.value, 10);
    expect(savedIn(papelao.id, w40)!.note, 'Fábrica parada');
    expect(savedIn(restos.id, w40)!.stored, 1);
  });

  testWidgets('mensal: mês na faixa, só tipos mensais, salvo no dia 1', (
    tester,
  ) async {
    seed('Papelão', WasteClass.classIIA);
    final entulho = seed('Entulho', WasteClass.classIIB, frequency: monthly);
    await pumpLaunch(tester, frequency: monthly);

    expect(find.text('Setembro/2026'), findsOneWidget);
    expect(find.text('01 a 30/09/2026'), findsOneWidget);
    expect(find.text('Papelão'), findsNothing);
    expect(find.text('Sem medição neste mês'), findsOneWidget);
    final next = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.chevron_right),
    );
    expect(next.onPressed, isNull);

    await type(tester, 'Entulho', '1250', '400');
    await save(tester);
    expect(find.text('Setembro/2026 salvo'), findsOneWidget);
    expect(savedIn(entulho.id, DateTime(2026, 9, 1))!.stored, 400);

    await tester.tap(find.byTooltip('Mês anterior'));
    await tester.pumpAndSettle();
    expect(find.text('Agosto/2026'), findsOneWidget);
    expect(find.text('Nenhum tipo neste período'), findsOneWidget);
  });

  testWidgets('período pela rota', (tester) async {
    seed('Óleo usado', WasteClass.classI);
    await pumpLaunch(tester, period: w39);
    expect(find.text('Semana 39'), findsOneWidget);
  });

  testWidgets('trocar de período com alteração pede confirmação', (
    tester,
  ) async {
    seed('Óleo usado', WasteClass.classI);
    await pumpLaunch(tester);
    await type(tester, 'Óleo usado', '10', '5');
    await tester.tap(find.byTooltip('Semana anterior'));
    await tester.pumpAndSettle();
    expect(find.text('Descartar alterações?'), findsOneWidget);
    expect(
      find.text('O que foi digitado nesta semana não foi salvo.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Descartar'));
    await tester.pumpAndSettle();
    expect(find.text('Semana 39'), findsOneWidget);
    expect(measurements.saved, isEmpty);
  });

  testWidgets('editar preserva a observação e apagar remove', (tester) async {
    final oleo = seed('Óleo usado', WasteClass.classI);
    measurements.seedMeasurement(
      oleo.id,
      w40,
      value: 10,
      stored: 5,
      note: 'pesado na balança nova',
    );
    await pumpLaunch(tester);
    await tester.enterText(field('Óleo usado', stored: true), '6');
    await tester.pump();
    await save(tester);
    expect(savedIn(oleo.id, w40)!.note, 'pesado na balança nova');
    expect(savedIn(oleo.id, w40)!.stored, 6);

    await type(tester, 'Óleo usado', '', '');
    await save(tester);
    expect(savedIn(oleo.id, w40), isNull);
  });

  testWidgets('sem tipos: vazio cadastra já com a frequência da tela', (
    tester,
  ) async {
    await pumpLaunch(tester, frequency: monthly);
    expect(find.text('Nenhum tipo de resíduo mensal'), findsOneWidget);
    await tester.tap(find.text('Cadastrar tipo'));
    await tester.pumpAndSettle();
    expect(find.text('Novo tipo'), findsOneWidget);
    final segmented = tester.widget<SegmentedButton<MeasurementFrequency>>(
      find.byType(SegmentedButton<MeasurementFrequency>),
    );
    expect(segmented.selected, {monthly});
  });

  testWidgets('desativado só aparece onde tem lançamento', (tester) async {
    final antigo = seed('Antigo', WasteClass.classI, archived: true);
    seed('Óleo usado', WasteClass.classI);
    measurements.seedMeasurement(antigo.id, w39, value: 1, stored: 1);
    await pumpLaunch(tester);
    expect(find.text('Antigo'), findsNothing);
    await tester.tap(find.byTooltip('Semana anterior'));
    await tester.pumpAndSettle();
    expect(find.text('Antigo'), findsOneWidget);
  });

  testWidgets('ação da faixa abre os tipos; voltar retorna', (tester) async {
    seed('Óleo usado', WasteClass.classI);
    await pumpLaunch(tester);
    await tester.tap(find.byTooltip('Tipos de resíduo'));
    await tester.pumpAndSettle();
    expect(find.text('Tipos de resíduo'), findsOneWidget);
    await tester.tap(find.byTooltip('Voltar'));
    await tester.pumpAndSettle();
    expect(find.text('Semana 40'), findsOneWidget);
  });

  testWidgets('fonte 2× sem estouro', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final oleo = seed('Lâmpadas fluorescentes de vapor', WasteClass.classI);
    seed('Papelão', WasteClass.classIIA);
    measurements.seedMeasurement(oleo.id, w39, value: 1250.5, stored: 980);
    await pumpLaunch(tester);
    expect(tester.takeException(), isNull);
    await tester.dragUntilVisible(
      row('Papelão'),
      find.byType(ListView),
      const Offset(0, -200),
    );
    await tester.enterText(field('Papelão'), '3');
    await tester.pump();
    await save(tester);
    expect(tester.takeException(), isNull);
  });
}
