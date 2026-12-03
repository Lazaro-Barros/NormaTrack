import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';

import '../../../helpers/fake_company_repository.dart';
import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('monta a tela da rota com a empresa carregada', (tester) async {
    final companies = FakeCompanyRepository(now: testNow);
    final company = await companies.seed(
      const CompanyInput(
        legalName: 'Empresa Alfa',
        enabledModules: {ModuleType.environmental},
      ),
    );
    await pumpApp(
      tester,
      repository: companies,
      initialLocation: AppRoutes.module(company.id, ModuleType.environmental),
    );
    expect(find.text('Empresa Alfa'), findsOneWidget);
  });

  testWidgets('empresa inexistente permite voltar à lista de empresas', (
    tester,
  ) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.module(
        'inexistente',
        ModuleType.environmental,
      ),
    );
    expect(find.text('Empresa não encontrada'), findsOneWidget);
    await tester.tap(find.text('Voltar'));
    await tester.pumpAndSettle();
    expect(find.text('Empresa não encontrada'), findsNothing);
    expect(find.text('Empresas'), findsWidgets);
  });
}
