import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/app/widgets/band_title.dart';
import 'package:normatrack/app/widgets/deadline_card.dart';
import 'package:normatrack/app/widgets/status_text.dart';
import 'package:normatrack/features/companies/domain/authority.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/deadlines/domain/deadline.dart';
import 'package:normatrack/features/deadlines/domain/deadline_category.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/waste_class.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

import '../../../helpers/fake_company_repository.dart';
import '../../../helpers/fake_deadline_repository.dart';
import '../../../helpers/fake_measurement_repository.dart';
import '../../../helpers/fake_treatment_station_repository.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late FakeCompanyRepository companies;
  late FakeDeadlineRepository deadlines;
  late FakeMeasurementRepository measurements;
  late String companyId;

  setUp(() async {
    companies = FakeCompanyRepository(now: testNow);
    deadlines = FakeDeadlineRepository(now: testNow, companies: companies);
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

  DeadlineInput input(
    String title,
    DateTime due, {
    DeadlineCategory category = DeadlineCategory.license,
    Authority? authority,
  }) => DeadlineInput(
    module: ModuleType.environmental,
    category: category,
    authority: authority,
    title: title,
    dueDate: due,
  );

  Future<void> pumpModule(WidgetTester tester, [String? location]) => pumpApp(
    tester,
    repository: companies,
    deadlineRepository: deadlines,
    measurementRepository: measurements,
    initialLocation:
        location ?? AppRoutes.module(companyId, ModuleType.environmental),
  );

  testWidgets('prazos em seções por categoria, sem seção vazia', (
    tester,
  ) async {
    await deadlines.seed(
      companyId,
      input(
        'Bomba dosadora',
        DateTime(2027, 3, 15),
        category: DeadlineCategory.maintenance,
      ),
    );
    await deadlines.seed(
      companyId,
      input(
        'Licença de Operação',
        DateTime(2026, 9, 26),
        authority: Authority.semace,
      ),
    );
    await pumpModule(tester);

    expect(find.widgetWithText(BandTitle, 'Ambiental'), findsOne);
    expect(find.text('Indústria Alfa Ltda'), findsOneWidget);
    expect(find.text('Licenças'), findsOneWidget);
    expect(find.text('Laudos'), findsNothing);
    expect(find.text('Manutenções'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Licenças')).dy,
      lessThan(tester.getTopLeft(find.text('Manutenções')).dy),
    );
    expect(find.byType(DeadlineCard), findsNWidgets(2));
    expect(find.text('Licença · SEMACE'), findsOneWidget);
    expect(find.text('Venceu'), findsOneWidget);
    expect(find.text('há 3 dias'), findsOneWidget);
    expect(find.text('MAR 27'), findsOneWidget);
  });

  testWidgets('vazio oferece cadastrar prazo', (tester) async {
    await pumpModule(tester);

    expect(find.text('Nenhum prazo em aberto'), findsOneWidget);
    await tester.tap(find.text('Cadastrar prazo'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(BandTitle, 'Novo prazo'), findsOne);
  });

  testWidgets('FAB abre novo prazo e o card abre o detalhe', (tester) async {
    await deadlines.seed(
      companyId,
      input('Licença de Operação', DateTime(2026, 10, 31)),
    );
    await pumpModule(tester);

    await tester.tap(find.text('Novo prazo'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(BandTitle, 'Novo prazo'), findsOne);
    await tester.tap(find.byTooltip('Fechar'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DeadlineCard));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(BandTitle, 'Licença de Operação'), findsOne);
    expect(find.text('Categoria'), findsOneWidget);
  });

  testWidgets('módulo desligado', (tester) async {
    await pumpModule(
      tester,
      AppRoutes.module(companyId, ModuleType.qualityControl),
    );
    expect(find.text('Módulo desligado'), findsOneWidget);
    expect(find.text('Editar empresa'), findsOneWidget);
  });

  testWidgets('módulo inexistente', (tester) async {
    await pumpModule(tester, '/empresas/$companyId/modulos/nada');
    expect(find.text('Módulo não encontrado'), findsOneWidget);
  });

  testWidgets('empresa inexistente', (tester) async {
    await pumpModule(
      tester,
      AppRoutes.module('nada', ModuleType.environmental),
    );
    expect(find.text('Empresa não encontrada'), findsOneWidget);
  });

  testWidgets('Encerrados: concluído e cancelado, sem renovados nem FAB', (
    tester,
  ) async {
    final laudo = await deadlines.seed(
      companyId,
      input(
        'Laudo da ETE',
        DateTime(2026, 8, 10),
        category: DeadlineCategory.labReport,
      ),
    );
    final lo = await deadlines.seed(
      companyId,
      input('Licença de Operação', DateTime(2026, 9, 26)),
    );
    final renovada = await deadlines.seed(
      companyId,
      input('Licença Antiga', DateTime(2026, 7, 1)),
    );
    await deadlines.complete(laudo.id, completedOn: DateTime(2026, 8, 5));
    await deadlines.cancel(lo.id);
    await deadlines.renew(renovada.id, newDueDate: DateTime(2027, 7, 1));
    await pumpModule(tester);

    expect(find.text('Novo prazo'), findsOneWidget);
    await tester.tap(find.text('Encerrados'));
    await tester.pumpAndSettle();

    expect(find.text('Novo prazo'), findsNothing);
    expect(find.byType(DeadlineCard), findsNWidgets(2));
    expect(find.text('Licença Antiga'), findsNothing);
    expect(find.text('Concluído'), findsOneWidget);
    expect(find.text('Cancelado'), findsOneWidget);
    // Mais recente primeiro.
    expect(
      tester.getTopLeft(find.text('Licença de Operação')).dy,
      lessThan(tester.getTopLeft(find.text('Laudo da ETE')).dy),
    );

    await tester.tap(find.text('Laudo da ETE'));
    await tester.pumpAndSettle();
    expect(find.text('Concluído em 05/08/2026'), findsOneWidget);
    await tester.tap(find.byTooltip('Voltar'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Em aberto'));
    await tester.pumpAndSettle();
    expect(find.text('Novo prazo'), findsOneWidget);
    expect(find.text('Licença Antiga'), findsOneWidget);
  });

  testWidgets('Encerrados vazio', (tester) async {
    await pumpModule(tester);
    await tester.tap(find.text('Encerrados'));
    await tester.pumpAndSettle();
    expect(find.text('Nenhum prazo encerrado'), findsOneWidget);
  });

  group('Automonitoramento (task 014)', () {
    // `testNow` = 29/09/2026, semana 40 (28/09 a 04/10).
    // Situação da linha "Ruídos" (a primeira) ou de outra linha [index].
    String status(WidgetTester tester, [int index = 0]) =>
        tester.widget<StatusText>(find.byType(StatusText).at(index)).label;

    testWidgets('sem pontos: "Nenhum ponto cadastrado" e vazio de prazos', (
      tester,
    ) async {
      await pumpModule(tester);
      expect(find.text('Automonitoramento'), findsOneWidget);
      expect(find.text('Ruídos'), findsOneWidget);
      expect(status(tester), 'Nenhum ponto cadastrado');
      expect(find.text('Resíduos'), findsOneWidget);
      expect(status(tester, 1), 'Nenhum tipo cadastrado');
      // Sem prazos, o card vazio fica abaixo da seção.
      expect(find.text('Nenhum prazo em aberto'), findsOneWidget);
      await tester.tap(find.text('Cadastrar prazo'));
      await tester.pumpAndSettle();
      expect(find.text('Novo prazo'), findsWidgets);
    });

    testWidgets('situações: atrasadas, a lançar e em dia', (tester) async {
      // Início na semana 38: 38 e 39 atrasadas, 40 a lançar.
      final p = measurements.seedPoint(
        companyId,
        'Portão',
        startDate: DateTime(2026, 9, 14),
      );
      measurements.seedPoint(companyId, 'Antigo', archived: true);
      await pumpModule(tester);
      expect(status(tester), '2 semanas atrasadas');
      expect(find.text('1 ponto · semanal'), findsOneWidget);

      measurements
        ..seedMeasurement(p.id, DateTime(2026, 9, 14), value: 60)
        ..seedMeasurement(p.id, DateTime(2026, 9, 21), note: 'Parada');
      await tester.pumpAndSettle();
      expect(status(tester), 'A lançar');

      measurements.seedMeasurement(p.id, DateTime(2026, 9, 28), value: 61);
      await tester.pumpAndSettle();
      expect(status(tester), 'Em dia');
    });

    testWidgets('tocar abre a semana atrasada mais antiga', (tester) async {
      measurements.seedPoint(
        companyId,
        'Portão',
        startDate: DateTime(2026, 9, 14),
      );
      await pumpModule(tester);
      await tester.tap(find.text('Ruídos'));
      await tester.pumpAndSettle();
      expect(find.text('Semana 38'), findsOneWidget);
      expect(find.text('14 a 20/09/2026'), findsOneWidget);
    });

    testWidgets('em dia: tocar abre a semana atual', (tester) async {
      final p = measurements.seedPoint(
        companyId,
        'Portão',
        startDate: DateTime(2026, 9, 28),
      );
      measurements.seedMeasurement(p.id, DateTime(2026, 9, 28), value: 61);
      await pumpModule(tester);
      await tester.tap(find.text('Ruídos'));
      await tester.pumpAndSettle();
      expect(find.text('Semana 40'), findsOneWidget);
    });

    testWidgets('Encerrados e outros módulos não mostram a seção', (
      tester,
    ) async {
      await pumpModule(tester);
      await tester.tap(find.text('Encerrados'));
      await tester.pumpAndSettle();
      expect(find.text('Automonitoramento'), findsNothing);
    });

    testWidgets('Produtos controlados não mostra a seção', (tester) async {
      final other = (await companies.seed(
        const CompanyInput(
          legalName: 'Beta',
          enabledModules: {ModuleType.controlledProducts},
        ),
      )).id;
      await pumpModule(
        tester,
        AppRoutes.module(other, ModuleType.controlledProducts),
      );
      expect(find.text('Automonitoramento'), findsNothing);
      expect(find.text('Nenhum prazo em aberto'), findsOneWidget);
    });

    group('ETE e ETA (task 017)', () {
      Future<void> scrollToStations(WidgetTester tester) =>
          tester.ensureVisible(find.text('ETE e ETA'));

      testWidgets('sem estações: tocar abre o cadastro pelo vazio', (
        tester,
      ) async {
        await pumpModule(tester);
        await scrollToStations(tester);
        expect(find.text('Nenhuma estação cadastrada'), findsOneWidget);
        await tester.tap(find.text('ETE e ETA'));
        await tester.pumpAndSettle();
        expect(find.text('Cadastrar estação'), findsOneWidget);
      });

      testWidgets('uma linha por estação ativa, com a situação', (
        tester,
      ) async {
        final stations = FakeTreatmentStationRepository(
          measurements,
          now: testNow,
        );
        final ete = stations.seed(
          companyId,
          'ETE principal',
          frequency: MeasurementFrequency.biweekly,
        );
        final eta = stations.seed(
          companyId,
          'SAAE de Jucas',
          context: MeasurementContext.water,
          weekdays: Weekdays([1, 2, 3, 4]),
        );
        stations.seed(companyId, 'Antiga', archived: true);
        measurements
          ..seedPoint(
            companyId,
            'pH',
            context: MeasurementContext.effluent,
            frequency: MeasurementFrequency.biweekly,
            stationId: ete.id,
            startDate: DateTime(2026, 9, 1),
          )
          ..seedPoint(
            companyId,
            'pH',
            context: MeasurementContext.water,
            frequency: MeasurementFrequency.daily,
            stationId: eta.id,
            startDate: DateTime(2026, 9, 29),
          );
        await pumpApp(
          tester,
          repository: companies,
          deadlineRepository: deadlines,
          stationRepository: stations,
          initialLocation: AppRoutes.module(
            companyId,
            ModuleType.environmental,
          ),
        );
        await tester.ensureVisible(find.text('Estações e parâmetros'));
        expect(find.text('ETE principal'), findsOneWidget);
        expect(find.text('ETE · quinzenal · 1 parâmetro'), findsOneWidget);
        expect(find.text('1 quinzena atrasada'), findsOneWidget);
        expect(find.text('SAAE de Jucas'), findsOneWidget);
        expect(
          find.text('ETA · seg, ter, qua, qui · 1 parâmetro'),
          findsOneWidget,
        );
        expect(find.text('A lançar'), findsWidgets);
        expect(find.text('Antiga'), findsNothing);
        expect(find.text('2 estações'), findsOneWidget);

        // Tocar abre a estação no período mais antigo.
        await tester.tap(find.text('ETE principal'));
        await tester.pumpAndSettle();
        expect(find.text('1ª quinzena de setembro'), findsOneWidget);
        await tester.tap(find.byTooltip('Voltar'));
        await tester.pumpAndSettle();

        // O caminho para o cadastro continua.
        await tester.ensureVisible(find.text('Estações e parâmetros'));
        await tester.tap(find.text('Estações e parâmetros'));
        await tester.pumpAndSettle();
        expect(find.text('ETE principal'), findsWidgets);
        expect(find.text('Desativadas'), findsOneWidget);
      });

      testWidgets('estação sem parâmetros e em dia', (tester) async {
        final stations = FakeTreatmentStationRepository(
          measurements,
          now: testNow,
        );
        stations.seed(companyId, 'ETE vazia');
        await pumpApp(
          tester,
          repository: companies,
          deadlineRepository: deadlines,
          stationRepository: stations,
          initialLocation: AppRoutes.module(
            companyId,
            ModuleType.environmental,
          ),
        );
        await tester.ensureVisible(find.text('Estações e parâmetros'));
        expect(find.text('Nenhum parâmetro'), findsWidgets);
        expect(find.text('Nenhuma estação cadastrada'), findsNothing);
      });
    });

    group('resíduos (task 016)', () {
      void seedType(String name, MeasurementFrequency f, {DateTime? start}) =>
          measurements.seedPoint(
            companyId,
            name,
            context: MeasurementContext.waste,
            frequency: f,
            wasteClass: WasteClass.classIIA,
            startDate: start ?? DateTime(2026, 9, 28),
          );

      testWidgets('uma frequência: "Resíduos" com tipos e situação', (
        tester,
      ) async {
        seedType('Papelão', MeasurementFrequency.weekly);
        seedType('Restos', MeasurementFrequency.weekly);
        await pumpModule(tester);
        expect(find.text('Resíduos'), findsOneWidget);
        expect(find.text('2 tipos · semanal'), findsOneWidget);
        expect(status(tester, 1), 'A lançar');

        await tester.tap(find.text('Resíduos'));
        await tester.pumpAndSettle();
        expect(find.text('Semana 40'), findsOneWidget);
        expect(find.text('Papelão'), findsOneWidget);
      });

      testWidgets('duas frequências: uma linha cada, com atrasos', (
        tester,
      ) async {
        seedType('Papelão', MeasurementFrequency.weekly);
        // Mensal desde julho: julho e agosto atrasados, setembro a lançar.
        seedType(
          'Entulho',
          MeasurementFrequency.monthly,
          start: DateTime(2026, 7, 10),
        );
        await pumpModule(tester);
        expect(find.text('Resíduos semanais'), findsOneWidget);
        expect(find.text('Resíduos mensais'), findsOneWidget);
        expect(find.text('1 tipo'), findsNWidgets(2));
        expect(status(tester, 1), 'A lançar');
        expect(status(tester, 2), '2 meses atrasados');

        await tester.tap(find.text('Resíduos mensais'));
        await tester.pumpAndSettle();
        expect(find.text('Julho/2026'), findsOneWidget);
        expect(find.text('Entulho'), findsOneWidget);
        expect(find.text('Papelão'), findsNothing);
      });

      testWidgets('sem tipos: tocar abre o cadastro pelo vazio', (
        tester,
      ) async {
        await pumpModule(tester);
        await tester.tap(find.text('Resíduos'));
        await tester.pumpAndSettle();
        expect(find.text('Nenhum tipo de resíduo semanal'), findsOneWidget);
        expect(find.text('Cadastrar tipo'), findsOneWidget);
      });
    });
  });
}
