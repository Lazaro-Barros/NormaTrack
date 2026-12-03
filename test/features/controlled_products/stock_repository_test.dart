import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/core/database/app_database.dart';
import 'package:normatrack/features/companies/data/local_company_repository.dart';
import 'package:normatrack/features/companies/domain/authority.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/controlled_products/data/local_controlled_product_repository.dart';
import 'package:normatrack/features/controlled_products/domain/controlled_product.dart';
import 'package:normatrack/features/controlled_products/domain/controlled_product_movement.dart';

void main() {
  late AppDatabase db;
  late LocalControlledProductRepository repo;
  late LocalCompanyRepository companies;
  late ControlledProduct pf;
  late ControlledProduct army;
  late ControlledProduct otherCompany;
  late DateTime now;

  const inbound = MovementType.inbound;
  const consumption = MovementType.consumption;
  final december = DateTime(2025, 12);
  final january = DateTime(2026, 1);

  BigInt kg(int quantity) => BigInt.from(quantity * StockQuantity.scale);
  Matcher failure(MovementFailure reason) => throwsA(
    isA<MovementException>().having((e) => e.failure, 'failure', reason),
  );
  Matcher productFailure(ControlledProductFailure reason) => throwsA(
    isA<ControlledProductException>().having(
      (e) => e.failure,
      'failure',
      reason,
    ),
  );

  Future<ControlledProduct> product(
    String companyId,
    String name,
    Authority authority,
  ) async {
    await repo.createProduct(
      companyId,
      ControlledProductInput(name: name, unit: 'kg', authority: authority),
    );
    return (await repo.watchProducts(companyId).first).singleWhere(
      (p) => p.name == name,
    );
  }

  Future<void> record(
    ControlledProduct product,
    MovementType type,
    DateTime day,
    String qty, {
    String? nf,
  }) => repo.recordMovement(
    product,
    type: type,
    date: day,
    quantity: StockQuantity.tryParse(qty)!,
    invoiceNumber: nf,
  );

  Future<StockHistory> history(ControlledProduct product) async => StockHistory(
    await repo.watchMovements(product.companyId, product.id).first,
  );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    var n = 0;
    String id() => 'id-${++n}';
    now = DateTime.utc(2026, 1, 28, 12);
    DateTime clock() => now;
    companies = LocalCompanyRepository(db, clock: clock, newId: id);
    repo = LocalControlledProductRepository(db, clock, id);
    Future<String> company(String name) async => (await companies.create(
      CompanyInput(
        legalName: name,
        enabledModules: {ModuleType.controlledProducts},
      ),
    )).id;
    final a = await company('Empresa Alfa');
    final b = await company('Empresa Beta');
    pf = await product(a, 'Produto A', Authority.federalPolice);
    army = await product(a, 'Produto B', Authority.army);
    otherCompany = await product(b, 'Produto A', Authority.federalPolice);
  });

  tearDown(() => db.close());

  test('dezembro fecha em 9 kg e janeiro abre em 9 kg', () async {
    expect((await history(pf)).available, kg(0));
    await expectLater(
      record(pf, consumption, december, '1'),
      failure(MovementFailure.insufficientStock),
    );
    expect((await history(pf)).movements, isEmpty);

    await record(pf, inbound, DateTime(2025, 12, 10), '10', nf: ' 000 ');
    await record(pf, consumption, DateTime(2025, 12, 12), '3');
    await record(pf, inbound, DateTime(2025, 12, 19), '4');
    await record(pf, consumption, DateTime(2025, 12, 20), '2');

    final decemberSummary = (await history(pf)).summarize(december);
    expect(decemberSummary.opening, kg(0));
    expect(decemberSummary.inbound, kg(14));
    expect(decemberSummary.consumed, kg(5));
    expect(decemberSummary.closing, kg(9));
    expect(decemberSummary.movements.length, 4);
    expect(decemberSummary.movements.first.invoiceNumber, '000');
    expect(decemberSummary.movements[2].invoiceNumber, isNull);

    final januarySummary = (await history(pf)).summarize(january);
    expect(januarySummary.opening, kg(9));
    expect(januarySummary.inbound, kg(0));
    expect(januarySummary.consumed, kg(0));
    expect(januarySummary.closing, kg(9));
    expect(januarySummary.movements, isEmpty);

    await expectLater(
      record(pf, consumption, january, '10'),
      failure(MovementFailure.insufficientStock),
    );
    expect((await history(pf)).available, kg(9));
    expect((await history(pf)).movements.length, 4);

    await record(pf, consumption, january, '9');
    final finalHistory = await history(pf);
    expect(finalHistory.available, kg(0));
    expect(finalHistory.summarize(january).consumed, kg(9));
    expect(finalHistory.summarize(january).closing, kg(0));
    expect(finalHistory.summarize(december).closing, kg(9));
  });

  test('ambos os órgãos e empresas têm estoques independentes', () async {
    await record(pf, inbound, december, '10');
    await expectLater(
      record(army, consumption, december, '1'),
      failure(MovementFailure.insufficientStock),
    );
    await expectLater(
      record(otherCompany, consumption, december, '1'),
      failure(MovementFailure.insufficientStock),
    );
    await record(army, inbound, december, '7');
    await record(army, consumption, december, '2');
    await record(otherCompany, inbound, december, '3');
    expect((await history(pf)).available, kg(10));
    expect((await history(army)).available, kg(5));
    expect((await history(otherCompany)).available, kg(3));
    expect(
      await repo.watchMovements(otherCompany.companyId, pf.id).first,
      isEmpty,
    );
    expect(
      await repo.watchMovements(pf.companyId, otherCompany.id).first,
      isEmpty,
    );
    final forged = ControlledProduct(
      id: pf.id,
      companyId: otherCompany.companyId,
      name: pf.name,
      unit: pf.unit,
      authority: pf.authority,
      archivedAt: null,
    );
    await expectLater(
      record(forged, inbound, december, '1'),
      productFailure(ControlledProductFailure.unavailable),
    );
  });

  test(
    'retroativo preserva cobertura posterior e segue a ordem do dia',
    () async {
      final first = DateTime(2025, 12, 10);
      final later = DateTime(2025, 12, 20);
      await record(pf, inbound, first, '10');
      await record(pf, consumption, later, '9');
      await record(pf, inbound, january, '10');
      // Há 11 kg no saldo atual e 10 kg nesta posição, mas o consumo
      // do dia 20 ficaria descoberto.
      await expectLater(
        record(pf, consumption, first, '2'),
        failure(MovementFailure.insufficientStock),
      );
      expect((await history(pf)).available, kg(11));

      await record(pf, inbound, first, '3');
      await record(pf, consumption, first, '4');
      final records = (await history(pf)).movements;
      expect(records.map((r) => r.position), [0, 1, 2, 0, 0]);
      expect(records.map((r) => r.quantity.milliunits), [
        10000,
        3000,
        4000,
        9000,
        10000,
      ]);
      expect((await history(pf)).summarize(december).closing, kg(0));
      await expectLater(
        record(pf, consumption, DateTime(2025, 12, 9), '1'),
        failure(MovementFailure.insufficientStock),
      );
    },
  );

  test('dois consumos concorrentes não conseguem usar o mesmo saldo', () async {
    await record(pf, inbound, january, '10');
    Future<bool> consume() async {
      try {
        await record(pf, consumption, january, '7');
        return true;
      } on MovementException catch (e) {
        expect(e.failure, MovementFailure.insufficientStock);
        return false;
      }
    }

    expect(
      await Future.wait([consume(), consume()]),
      unorderedEquals([true, false]),
    );
    final result = await history(pf);
    expect(result.available, kg(3));
    expect(result.movements.length, 2);
  });

  test('desativação preserva o diário e impede entradas e consumos', () async {
    await record(army, inbound, january, '2');
    await repo.setArchived(army.companyId, army.id, true);
    await expectLater(
      record(army, inbound, january, '1'),
      productFailure(ControlledProductFailure.unavailable),
    );
    await expectLater(
      record(army, consumption, january, '1'),
      productFailure(ControlledProductFailure.unavailable),
    );
    expect((await history(army)).available, kg(2));
    expect((await history(army)).movements.length, 1);

    await repo.setArchived(army.companyId, army.id, false);
    await record(army, consumption, january, '2');
    expect((await history(army)).available, kg(0));
  });

  test('trava unidade e órgão após a primeira movimentação', () async {
    final c = pf.companyId;
    await repo.updateProduct(
      c,
      pf.id,
      const ControlledProductInput(
        name: 'Produto A',
        unit: 'L',
        authority: Authority.army,
      ),
    );
    await expectLater(
      record(pf, inbound, january, '1'),
      productFailure(ControlledProductFailure.locked),
    );
    final changed = (await repo.watchProducts(c).first).singleWhere(
      (p) => p.id == pf.id,
    );
    await record(changed, inbound, january, '1');
    await expectLater(
      repo.updateProduct(
        c,
        pf.id,
        const ControlledProductInput(
          name: 'Novo nome',
          unit: 'kg',
          authority: Authority.army,
        ),
      ),
      productFailure(ControlledProductFailure.locked),
    );
    await expectLater(
      repo.updateProduct(
        c,
        pf.id,
        const ControlledProductInput(
          name: 'Novo nome',
          unit: 'L',
          authority: Authority.federalPolice,
        ),
      ),
      productFailure(ControlledProductFailure.locked),
    );
    await repo.updateProduct(
      c,
      pf.id,
      const ControlledProductInput(
        name: 'Novo nome',
        unit: 'L',
        authority: Authority.army,
      ),
    );
    expect(
      (await repo.watchProducts(c).first)
          .singleWhere((p) => p.id == pf.id)
          .name,
      'Novo nome',
    );
  });

  test(
    'datas futuras, NF em consumo e imprecisão decimal são recusados',
    () async {
      await expectLater(
        record(pf, inbound, DateTime(2026, 1, 29), '1'),
        failure(MovementFailure.invalidDate),
      );
      await record(pf, inbound, DateTime(2026, 1, 28, 23), '0.1');
      await record(pf, inbound, DateTime(2026, 1, 28), '0,2', nf: '   ');
      final before = await history(pf);
      expect(before.available, BigInt.from(300));
      expect(before.movements.last.invoiceNumber, isNull);
      await expectLater(
        record(pf, consumption, DateTime(2026, 1, 28), '0,300', nf: '000'),
        failure(MovementFailure.invalidInvoice),
      );
      await record(pf, consumption, DateTime(2026, 1, 28), '0,300');
      expect((await history(pf)).available, BigInt.zero);
      for (final value in [
        '',
        '0',
        '-1',
        '+1',
        '0,0001',
        '1000000',
        '1.000,50',
        '1e3',
      ]) {
        expect(StockQuantity.tryParse(value), isNull, reason: value);
      }
      expect(StockQuantity.tryParse('0,001')?.milliunits, 1);
      expect(StockQuantity.tryParse('999999,999')?.milliunits, 999999999);
    },
  );
}
