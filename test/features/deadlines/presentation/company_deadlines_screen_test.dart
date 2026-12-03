import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/app/widgets/band_title.dart';
import 'package:normatrack/app/widgets/deadline_card.dart';
import 'package:normatrack/features/companies/domain/authority.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/deadlines/domain/deadline.dart';
import 'package:normatrack/features/deadlines/domain/deadline_category.dart';

import '../../../helpers/fake_company_repository.dart';
import '../../../helpers/fake_deadline_repository.dart';
import '../../../helpers/fake_measurement_repository.dart';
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
      const CompanyInput(legalName: 'Indústria Alfa Ltda'),
    )).id;
  });

  DeadlineInput input(
    String title,
    DateTime due, {
    DeadlineCategory category = DeadlineCategory.license,
    Authority? authority,
  }) => DeadlineInput(
    category: category,
    authority: authority,
    title: title,
    dueDate: due,
  );

  Future<void> pumpDeadlines(WidgetTester tester, [String? location]) =>
      pumpApp(
        tester,
        repository: companies,
        deadlineRepository: deadlines,
        measurementRepository: measurements,
        initialLocation: location ?? AppRoutes.deadlines(companyId),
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
    await pumpDeadlines(tester);

    expect(find.widgetWithText(BandTitle, 'Prazos'), findsOne);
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
    await pumpDeadlines(tester);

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
    await pumpDeadlines(tester);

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

  testWidgets('empresa inexistente', (tester) async {
    await pumpDeadlines(tester, AppRoutes.deadlines('nada'));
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
    await pumpDeadlines(tester);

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
    await pumpDeadlines(tester);
    await tester.tap(find.text('Encerrados'));
    await tester.pumpAndSettle();
    expect(find.text('Nenhum prazo encerrado'), findsOneWidget);
  });
}
