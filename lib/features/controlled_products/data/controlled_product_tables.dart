import 'package:drift/drift.dart';

import '../../../core/database/converters.dart';
import '../../companies/data/company_tables.dart';

@TableIndex(name: 'controlled_products_company', columns: {#companyId})
@DataClassName('ControlledProductRow')
class ControlledProducts extends Table with EntityColumns {
  TextColumn get companyId => text().references(Companies, #id)();
  TextColumn get name => text()();
  TextColumn get unit => text()();
  // Drift gera a referência à coluna no SQL.
  TextColumn get authority =>
      // ignore: recursive_getters
      text().check(authority.isIn(const ['federal_police', 'army']))();
  DateTimeColumn get archivedAt => dateTime().nullable()();
}

@DataClassName('ControlledProductMovementRow')
class ControlledProductMovements extends Table with EntityColumns {
  TextColumn get productId => text().references(ControlledProducts, #id)();
  TextColumn get type => text()();
  TextColumn get date => text().map(const DateOnlyConverter())();
  IntColumn get position => integer()();
  IntColumn get milliunits => integer()();
  TextColumn get invoiceNumber => text().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {productId, date, position},
  ];

  @override
  List<String> get customConstraints => [
    "CHECK (type IN ('inbound', 'consumption'))",
    'CHECK (position >= 0)',
    'CHECK (milliunits BETWEEN 1 AND 999999999)',
    "CHECK (type = 'inbound' OR invoice_number IS NULL)",
  ];
}
