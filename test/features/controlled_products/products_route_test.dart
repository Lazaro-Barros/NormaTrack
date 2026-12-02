import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';

import '../../helpers/fake_company_repository.dart';
import '../../helpers/pump_app.dart';

void main() {
  testWidgets('cadastro respeita o módulo da empresa', (tester) async {
    final companies = FakeCompanyRepository();
    final company = await companies.seed(
      const CompanyInput(legalName: 'Empresa sem módulo'),
    );
    await pumpApp(
      tester,
      repository: companies,
      initialLocation: AppRoutes.products(company.id),
    );
    expect(find.text('Módulo desligado'), findsOneWidget);
    expect(find.text('Novo produto'), findsNothing);
  });

  testWidgets('módulo habilitado oferece acesso ao cadastro junto aos prazos', (
    tester,
  ) async {
    final companies = FakeCompanyRepository();
    final company = await companies.seed(
      const CompanyInput(
        legalName: 'Empresa com módulo',
        enabledModules: {ModuleType.controlledProducts},
      ),
    );
    await pumpApp(
      tester,
      repository: companies,
      initialLocation: AppRoutes.module(
        company.id,
        ModuleType.controlledProducts,
      ),
    );
    expect(find.text('Produtos cadastrados'), findsOneWidget);
    expect(find.text('Novo prazo'), findsOneWidget);
  });
}
