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
