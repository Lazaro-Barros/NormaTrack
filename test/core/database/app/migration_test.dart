// dart format width=80
// ignore_for_file: unused_local_variable, unused_import
import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:normatrack/core/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated/schema.dart';

import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;
import 'generated/schema_v4.dart' as v4;
import 'generated/schema_v5.dart' as v5;
import 'generated/schema_v6.dart' as v6;
import 'generated/schema_v7.dart' as v7;
import 'generated/schema_v8.dart' as v8;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('simple database migrations', () {
    // These simple tests verify all possible schema updates with a simple (no
    // data) migration. This is a quick way to ensure that written database
    // migrations properly alter the schema.
    const versions = GeneratedHelper.versions;
    for (final (i, fromVersion) in versions.indexed) {
      group('from $fromVersion', () {
        for (final toVersion in versions.skip(i + 1)) {
          test('to $toVersion', () async {
            final schema = await verifier.schemaAt(fromVersion);
            final db = AppDatabase(schema.newConnection());
            await verifier.migrateAndValidate(db, toVersion);
            await db.close();
          });
        }
      });
    }
  });

  // A v2 só cria tabelas; este teste garante que empresas, módulos e
  // registros gravados na v1 continuam iguais depois da migração.
  test('migration from v1 to v2 does not corrupt data', () async {
    const at = '2026-01-01T00:00:00.000Z';
    final oldCompaniesData = [
      const v1.CompaniesData(
        id: 'c1',
        createdAt: at,
        updatedAt: at,
        legalName: 'Indústria Alfa Ltda',
        cnpj: '11222333000181',
      ),
    ];
    final expectedNewCompaniesData = [
      const v2.CompaniesData(
        id: 'c1',
        createdAt: at,
        updatedAt: at,
        legalName: 'Indústria Alfa Ltda',
        cnpj: '11222333000181',
      ),
    ];

    final oldCompanyModulesData = [
      const v1.CompanyModulesData(
        id: 'm1',
        createdAt: at,
        updatedAt: at,
        companyId: 'c1',
        moduleType: 'environmental',
        enabled: 1,
      ),
    ];
    final expectedNewCompanyModulesData = [
      const v2.CompanyModulesData(
        id: 'm1',
        createdAt: at,
        updatedAt: at,
        companyId: 'c1',
        moduleType: 'environmental',
        enabled: 1,
      ),
    ];

    final oldCompanyAuthoritiesData = [
      const v1.CompanyAuthoritiesData(
        id: 'a1',
        createdAt: at,
        updatedAt: at,
        companyId: 'c1',
        authority: 'semace',
        status: 'registered',
        validUntil: '2027-03-31',
      ),
    ];
    final expectedNewCompanyAuthoritiesData = [
      const v2.CompanyAuthoritiesData(
        id: 'a1',
        createdAt: at,
        updatedAt: at,
        companyId: 'c1',
        authority: 'semace',
        status: 'registered',
        validUntil: '2027-03-31',
      ),
    ];

    await verifier.testWithDataIntegrity(
      oldVersion: 1,
      newVersion: 2,
      createOld: v1.DatabaseAtV1.new,
      createNew: v2.DatabaseAtV2.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insertAll(oldDb.companies, oldCompaniesData);
        batch.insertAll(oldDb.companyModules, oldCompanyModulesData);
        batch.insertAll(oldDb.companyAuthorities, oldCompanyAuthoritiesData);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.deadlines).get(), isEmpty);
        expect(
          expectedNewCompaniesData,
          await newDb.select(newDb.companies).get(),
        );
        expect(
          expectedNewCompanyModulesData,
          await newDb.select(newDb.companyModules).get(),
        );
        expect(
          expectedNewCompanyAuthoritiesData,
          await newDb.select(newDb.companyAuthorities).get(),
        );
      },
    );
  });

  // A v3 só cria as tabelas de medições (task 013): tudo o que a v2 tinha
  // continua igual, coluna a coluna.
  test('migration from v2 to v3 does not corrupt data', () async {
    const at = '2026-11-26T12:00:00.000Z';
    const company = v2.CompaniesData(
      id: 'c1',
      createdAt: at,
      updatedAt: at,
      legalName: 'Alfa To To To To',
      cnpj: '11222333000181',
      archivedAt: at,
    );
    const module = v2.CompanyModulesData(
      id: 'm1',
      createdAt: at,
      updatedAt: at,
      companyId: 'c1',
      moduleType: 'environmental',
      enabled: 1,
    );
    const authority = v2.CompanyAuthoritiesData(
      id: 'a1',
      createdAt: at,
      updatedAt: at,
      companyId: 'c1',
      authority: 'semace',
      status: 'registered',
      validUntil: '2027-03-31',
    );
    const previous = v2.DeadlinesData(
      id: 'd1',
      createdAt: at,
      updatedAt: at,
      companyId: 'c1',
      module: 'environmental',
      category: 'license',
      authority: 'semace',
      title: 'Licença de operação',
      dueDate: '2026-12-01',
      status: 'renewed',
    );
    const current = v2.DeadlinesData(
      id: 'd2',
      createdAt: at,
      updatedAt: at,
      companyId: 'c1',
      module: 'environmental',
      category: 'license',
      title: 'Licença de operação',
      dueDate: '2027-12-01',
      status: 'active',
      previousDeadlineId: 'd1',
    );
    const reminder = v2.DeadlineRemindersData(
      id: 'r1',
      createdAt: at,
      updatedAt: at,
      deletedAt: at,
      deadlineId: 'd2',
      daysBefore: 150,
    );

    List<Map<String, dynamic>> json(Iterable<dynamic> rows) => [
      for (final r in rows) (r as dynamic).toJson() as Map<String, dynamic>,
    ];

    await verifier.testWithDataIntegrity(
      oldVersion: 2,
      newVersion: 3,
      createOld: v2.DatabaseAtV2.new,
      createNew: v3.DatabaseAtV3.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insert(oldDb.companies, company);
        batch.insert(oldDb.companyModules, module);
        batch.insert(oldDb.companyAuthorities, authority);
        batch.insertAll(oldDb.deadlines, [previous, current]);
        batch.insert(oldDb.deadlineReminders, reminder);
      },
      validateItems: (newDb) async {
        expect(
          json(await newDb.select(newDb.companies).get()),
          json([company]),
        );
        expect(
          json(await newDb.select(newDb.companyModules).get()),
          json([module]),
        );
        expect(
          json(await newDb.select(newDb.companyAuthorities).get()),
          json([authority]),
        );
        expect(
          json(await newDb.select(newDb.deadlines).get()),
          json([previous, current]),
        );
        expect(
          json(await newDb.select(newDb.deadlineReminders).get()),
          json([reminder]),
        );
        expect(await newDb.select(newDb.measurementParameters).get(), isEmpty);
        expect(await newDb.select(newDb.measurements).get(), isEmpty);
      },
    );
  });

  // A v4 só acrescenta colunas nulas (task 016); parâmetros e medições da v3
  // continuam iguais e as colunas novas ficam nulas.
  test('migration from v3 to v4 does not corrupt data', () async {
    const at = '2026-11-26T12:00:00.000Z';
    const company = v3.CompaniesData(
      id: 'c1',
      createdAt: at,
      updatedAt: at,
      legalName: 'Alfa',
    );
    const parameter = v3.MeasurementParametersData(
      id: 'p1',
      createdAt: at,
      updatedAt: at,
      companyId: 'c1',
      context: 'noise',
      name: 'Portão principal',
      unit: 'dB(A)',
      frequency: 'weekly',
      position: 0,
      startDate: '2026-11-18',
      limitMax: 70,
      archivedAt: at,
    );
    const measured = v3.MeasurementsData(
      id: 'm1',
      createdAt: at,
      updatedAt: at,
      parameterId: 'p1',
      periodStart: '2026-11-16',
      value: 61.8,
      note: 'chuva',
    );
    const skipped = v3.MeasurementsData(
      id: 'm2',
      createdAt: at,
      updatedAt: at,
      deletedAt: at,
      parameterId: 'p1',
      periodStart: '2026-11-23',
      note: 'Fábrica parada',
    );

    await verifier.testWithDataIntegrity(
      oldVersion: 3,
      newVersion: 4,
      createOld: v3.DatabaseAtV3.new,
      createNew: v4.DatabaseAtV4.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insert(oldDb.companies, company);
        batch.insert(oldDb.measurementParameters, parameter);
        batch.insertAll(oldDb.measurements, [measured, skipped]);
      },
      validateItems: (newDb) async {
        final params = await newDb.select(newDb.measurementParameters).get();
        expect(params, [
          const v4.MeasurementParametersData(
            id: 'p1',
            createdAt: at,
            updatedAt: at,
            companyId: 'c1',
            context: 'noise',
            name: 'Portão principal',
            unit: 'dB(A)',
            frequency: 'weekly',
            position: 0,
            startDate: '2026-11-18',
            limitMax: 70,
            archivedAt: at,
          ),
        ]);
        expect(await newDb.select(newDb.measurements).get(), [
          const v4.MeasurementsData(
            id: 'm1',
            createdAt: at,
            updatedAt: at,
            parameterId: 'p1',
            periodStart: '2026-11-16',
            value: 61.8,
            note: 'chuva',
          ),
          const v4.MeasurementsData(
            id: 'm2',
            createdAt: at,
            updatedAt: at,
            deletedAt: at,
            parameterId: 'p1',
            periodStart: '2026-11-23',
            note: 'Fábrica parada',
          ),
        ]);
      },
    );
  });

  // A v5 cria as estações e acrescenta `station_id` nulo (task 017); o que a
  // v4 tinha continua igual.
  test('migration from v4 to v5 does not corrupt data', () async {
    const at = '2026-11-30T12:00:00.000Z';
    const company = v4.CompaniesData(
      id: 'c1',
      createdAt: at,
      updatedAt: at,
      legalName: 'Alfa',
    );
    const type = v4.MeasurementParametersData(
      id: 'p1',
      createdAt: at,
      updatedAt: at,
      companyId: 'c1',
      context: 'waste',
      name: 'Óleo usado',
      unit: 'kg',
      frequency: 'weekly',
      position: 0,
      startDate: '2026-11-18',
      wasteClass: 'class_i',
    );
    const record = v4.MeasurementsData(
      id: 'm1',
      createdAt: at,
      updatedAt: at,
      parameterId: 'p1',
      periodStart: '2026-11-23',
      value: 310,
      storedValue: 0,
    );

    await verifier.testWithDataIntegrity(
      oldVersion: 4,
      newVersion: 5,
      createOld: v4.DatabaseAtV4.new,
      createNew: v5.DatabaseAtV5.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insert(oldDb.companies, company);
        batch.insert(oldDb.measurementParameters, type);
        batch.insert(oldDb.measurements, record);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.measurementParameters).get(), [
          const v5.MeasurementParametersData(
            id: 'p1',
            createdAt: at,
            updatedAt: at,
            companyId: 'c1',
            context: 'waste',
            name: 'Óleo usado',
            unit: 'kg',
            frequency: 'weekly',
            position: 0,
            startDate: '2026-11-18',
            wasteClass: 'class_i',
          ),
        ]);
        expect(await newDb.select(newDb.measurements).get(), [
          const v5.MeasurementsData(
            id: 'm1',
            createdAt: at,
            updatedAt: at,
            parameterId: 'p1',
            periodStart: '2026-11-23',
            value: 310,
            storedValue: 0,
          ),
        ]);
        expect(await newDb.select(newDb.treatmentStations).get(), isEmpty);
        expect(
          await newDb.select(newDb.treatmentStationSchedules).get(),
          isEmpty,
        );
      },
    );
  });
  test('migration from v5 to v6 preserves existing rows', () async {
    const at = '2026-12-02T12:00:00.000Z';
    await verifier.testWithDataIntegrity(
      oldVersion: 5,
      newVersion: 6,
      createOld: v5.DatabaseAtV5.new,
      createNew: v6.DatabaseAtV6.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insert(
          oldDb.companies,
          const v5.CompaniesData(
            id: 'empresa',
            createdAt: at,
            updatedAt: at,
            legalName: 'Empresa anterior',
          ),
        );
        batch.insert(
          oldDb.companyModules,
          const v5.CompanyModulesData(
            id: 'modulo',
            createdAt: at,
            updatedAt: at,
            companyId: 'empresa',
            moduleType: 'controlled_products',
            enabled: 1,
          ),
        );
      },
      validateItems: (db) async {
        expect(
          (await db.select(db.companies).getSingle()).legalName,
          'Empresa anterior',
        );
        expect((await db.select(db.companyModules).getSingle()).enabled, 1);
        expect(await db.select(db.controlledProducts).get(), isEmpty);
      },
    );
  });
  test('migration from v6 to v7 preserves archived products', () async {
    const at = '2026-12-02T12:00:00.000Z';
    await verifier.testWithDataIntegrity(
      oldVersion: 6,
      newVersion: 7,
      createOld: v6.DatabaseAtV6.new,
      createNew: v7.DatabaseAtV7.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch.insert(
          oldDb.companies,
          const v6.CompaniesData(
            id: 'empresa',
            createdAt: at,
            updatedAt: at,
            legalName: 'Empresa anterior',
          ),
        );
        batch.insert(
          oldDb.controlledProducts,
          const v6.ControlledProductsData(
            id: 'produto',
            companyId: 'empresa',
            createdAt: at,
            updatedAt: at,
            name: 'Produto fictício',
            unit: 'kg',
            authority: 'army',
            archivedAt: at,
          ),
        );
      },
      validateItems: (db) async {
        final product = await db.select(db.controlledProducts).getSingle();
        expect(product.id, 'produto');
        expect(product.companyId, 'empresa');
        expect(product.name, 'Produto fictício');
        expect(product.unit, 'kg');
        expect(product.authority, 'army');
        expect(product.archivedAt, at);
        expect(await db.select(db.controlledProductMovements).get(), isEmpty);
      },
    );
  });
  test('migration from v7 to v8 keeps deadlines', () async {
    const at = '2026-12-03T12:00:00.000Z';
    const first = v7.DeadlinesData(
      id: 'first',
      companyId: 'c',
      module: 'environmental',
      category: 'license',
      authority: 'semace',
      title: 'Licença',
      dueDate: '2026-12-31',
      status: 'renewed',
      createdAt: at,
      updatedAt: at,
    );
    final next = first.copyWith(
      id: 'next',
      module: 'quality_control',
      status: 'active',
      dueDate: '2027-12-31',
      previousDeadlineId: const Value('first'),
    );
    const reminder = v7.DeadlineRemindersData(
      id: 'r',
      deadlineId: 'next',
      daysBefore: 30,
      createdAt: at,
      updatedAt: at,
    );
    await verifier.testWithDataIntegrity(
      oldVersion: 7,
      newVersion: 8,
      createOld: v7.DatabaseAtV7.new,
      createNew: v8.DatabaseAtV8.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, db) {
        batch.insert(
          db.companies,
          const v7.CompaniesData(
            id: 'c',
            legalName: 'Alfa',
            createdAt: at,
            updatedAt: at,
          ),
        );
        batch.insertAll(db.deadlines, [first, next]);
        batch.insert(db.deadlineReminders, reminder);
      },
      validateItems: (db) async {
        expect(
          (await db.select(db.deadlines).get()).map((r) => r.toJson()),
          unorderedEquals([
            for (final old in [first, next]) old.toJson()..remove('module'),
          ]),
        );
        expect(
          (await db.select(db.deadlineReminders).getSingle()).toJson(),
          reminder.toJson(),
        );
        final columns = await db
            .customSelect('PRAGMA table_info(deadlines)')
            .get();
        expect(
          columns.map((r) => r.read<String>('name')),
          isNot(contains('module')),
        );
      },
    );
  });
}
