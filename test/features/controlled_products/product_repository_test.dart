import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/core/database/app_database.dart';
import 'package:normatrack/features/companies/data/local_company_repository.dart';
import 'package:normatrack/features/companies/domain/authority.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/controlled_products/data/local_controlled_product_repository.dart';
import 'package:normatrack/features/controlled_products/domain/controlled_product.dart';

void main() {
  test(
    'cadastro por empresa e órgão, edição, desativação e reativação',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      DateTime clock() => DateTime.utc(2026, 12, 2, 12);
      var sequence = 0;
      String id() => 'id-${++sequence}';
      final companies = LocalCompanyRepository(db, clock: clock, newId: id);
      final products = LocalControlledProductRepository(db, clock, id);

      Future<String> company(String name, {bool enabled = true}) async =>
          (await companies.create(
            CompanyInput(
              legalName: name,
              enabledModules: {if (enabled) ModuleType.controlledProducts},
            ),
          )).id;

      final a = await company('Empresa A');
      final b = await company('Empresa B');
      final disabled = await company('Módulo desligado', enabled: false);
      const pf = ControlledProductInput(
        name: ' Produto PF ',
        unit: ' kg ',
        authority: Authority.federalPolice,
      );
      const army = ControlledProductInput(
        name: 'Produto Exército',
        unit: 'L',
        authority: Authority.army,
      );
      await products.createProduct(a, pf);
      await products.createProduct(b, army);
      final product = await products
          .watchProducts(a)
          .first
          .then((rows) => rows.single);
      expect(product.name, 'Produto PF');
      expect(product.unit, 'kg');
      expect(product.authority, Authority.federalPolice);
      expect(
        (await products.watchProducts(b).first).single.authority,
        Authority.army,
      );
      await expectLater(
        products.createProduct(disabled, pf),
        throwsA(isA<ControlledProductException>()),
      );
      await expectLater(
        products.updateProduct(b, product.id, army),
        throwsA(isA<ControlledProductException>()),
      );
      await expectLater(
        products.createProduct(
          a,
          const ControlledProductInput(
            name: 'Outro',
            unit: 'kg',
            authority: Authority.anvisa,
          ),
        ),
        throwsA(isA<ControlledProductException>()),
      );

      await products.updateProduct(a, product.id, army);
      await products.setArchived(a, product.id, true);
      final archived = (await products.watchProducts(a).first).single;
      expect(archived.id, product.id);
      expect(archived.authority, Authority.army);
      expect(archived.isArchived, isTrue);
      await products.setArchived(a, product.id, false);
      expect(
        (await products.watchProducts(a).first).single.isArchived,
        isFalse,
      );
    },
  );
}
