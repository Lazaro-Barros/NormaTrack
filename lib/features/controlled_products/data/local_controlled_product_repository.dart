import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/id_generator.dart';
import '../../companies/domain/authority.dart';
import '../../companies/domain/module_type.dart';
import '../domain/controlled_product.dart';
import '../domain/controlled_product_movement.dart';
import '../domain/controlled_product_repository.dart';
import 'controlled_product_tables.dart';

final controlledProductRepositoryProvider =
    Provider<ControlledProductRepository>(
      (ref) => LocalControlledProductRepository(
        ref.watch(appDatabaseProvider),
        ref.watch(clockProvider),
        ref.watch(idGeneratorProvider),
      ),
    );

class LocalControlledProductRepository implements ControlledProductRepository {
  LocalControlledProductRepository(this._db, this._clock, this._id);

  final AppDatabase _db;
  final Clock _clock;
  final IdGenerator _id;

  @override
  Stream<List<ControlledProduct>> watchProducts(String companyId) =>
      (_db.select(_db.controlledProducts)
            ..where((t) => t.companyId.equals(companyId) & t.deletedAt.isNull())
            ..orderBy([
              (t) => OrderingTerm.asc(t.name),
              (t) => OrderingTerm.asc(t.id),
            ]))
          .watch()
          .map(
            (rows) => [
              for (final row in rows)
                ControlledProduct(
                  id: row.id,
                  companyId: row.companyId,
                  name: row.name,
                  unit: row.unit,
                  authority: Authority.fromCode(row.authority),
                  archivedAt: row.archivedAt,
                ),
            ],
          );

  @override
  Future<void> createProduct(String companyId, ControlledProductInput input) =>
      _db.transaction(() async {
        await _requireCompany(companyId);
        final data = input.normalized();
        final now = _clock().toUtc();
        await _db
            .into(_db.controlledProducts)
            .insert(
              ControlledProductsCompanion.insert(
                id: _id(),
                companyId: companyId,
                createdAt: now,
                updatedAt: now,
                name: data.name,
                unit: data.unit,
                authority: data.authority.code,
              ),
            );
      });

  @override
  Future<void> updateProduct(
    String companyId,
    String productId,
    ControlledProductInput input,
  ) => _db.transaction(() async {
    final product = await _requireProduct(companyId, productId);
    final data = input.normalized();
    final changesUnitOrAuthority =
        product.unit != data.unit || product.authority != data.authority.code;
    // TODO(RF-PCT-02): confirmar bloqueio dos campos que dão contexto ao histórico (C34).
    if (changesUnitOrAuthority &&
        await (_movementQuery(
              companyId,
              productId,
            )..limit(1)).getSingleOrNull() !=
            null) {
      throw const ControlledProductException(ControlledProductFailure.locked);
    }
    await (_db.update(
      _db.controlledProducts,
    )..where((t) => t.id.equals(productId))).write(
      ControlledProductsCompanion(
        name: Value(data.name),
        unit: Value(data.unit),
        authority: Value(data.authority.code),
        updatedAt: Value(_clock().toUtc()),
      ),
    );
  });

  @override
  Future<void> setArchived(String companyId, String productId, bool archived) =>
      _db.transaction(() async {
        final product = await _requireProduct(companyId, productId);
        // TODO(RF-PCT-02): confirmar desativação reversível (C34).
        if ((product.archivedAt != null) == archived) return;
        final now = _clock().toUtc();
        await (_db.update(
          _db.controlledProducts,
        )..where((t) => t.id.equals(productId))).write(
          ControlledProductsCompanion(
            archivedAt: Value(archived ? now : null),
            updatedAt: Value(now),
          ),
        );
      });

  SimpleSelectStatement<
    ControlledProductMovements,
    ControlledProductMovementRow
  >
  _movementQuery(String companyId, String productId) {
    final products = _db.controlledProducts;
    final scope = _db.selectOnly(products)
      ..addColumns([products.id])
      ..where(
        products.id.equals(productId) &
            products.companyId.equals(companyId) &
            products.deletedAt.isNull(),
      );
    return _db.select(_db.controlledProductMovements)
      ..where((t) => t.productId.isInQuery(scope) & t.deletedAt.isNull())
      ..orderBy([
        (t) => OrderingTerm.asc(t.date),
        (t) => OrderingTerm.asc(t.position),
      ]);
  }

  List<ControlledProductMovement> _mapMovements(
    List<ControlledProductMovementRow> rows,
  ) => [
    for (final row in rows)
      ControlledProductMovement(
        id: row.id,
        type: MovementType.fromCode(row.type),
        date: row.date,
        position: row.position,
        quantity: StockQuantity.fromMilliunits(row.milliunits),
        invoiceNumber: row.invoiceNumber,
      ),
  ];

  @override
  Stream<List<ControlledProductMovement>> watchMovements(
    String companyId,
    String productId,
  ) => _movementQuery(companyId, productId).watch().map(_mapMovements);

  @override
  Future<void> recordMovement(
    ControlledProduct product, {
    required MovementType type,
    required DateTime date,
    required StockQuantity quantity,
    String? invoiceNumber,
  }) => _db.transaction(() async {
    final current = await _requireProduct(product.companyId, product.id);
    if (current.archivedAt != null) {
      throw const ControlledProductException(
        ControlledProductFailure.unavailable,
      );
    }
    if (current.unit != product.unit ||
        current.authority != product.authority.code) {
      throw const ControlledProductException(ControlledProductFailure.locked);
    }

    final now = _clock();
    final local = now.toLocal();
    final today = DateTime(local.year, local.month, local.day);
    final day = DateTime(date.year, date.month, date.day);
    // TODO(RF-PCT-03): confirmar a janela de datas de lançamento (C34).
    if (day.year < 1 || day.isAfter(today)) {
      throw const MovementException(MovementFailure.invalidDate);
    }
    // TODO(RF-PCT-03): confirmar NF opcional em entradas (C33).
    final invoice = invoiceNumber?.trim();
    if (type == MovementType.consumption &&
        invoice != null &&
        invoice.isNotEmpty) {
      throw const MovementException(MovementFailure.invalidInvoice);
    }

    final history = StockHistory(
      _mapMovements(await _movementQuery(product.companyId, product.id).get()),
    );
    final position = history.positionFor(day, type, quantity);
    await _db
        .into(_db.controlledProductMovements)
        .insert(
          ControlledProductMovementsCompanion.insert(
            id: _id(),
            createdAt: now.toUtc(),
            updatedAt: now.toUtc(),
            productId: product.id,
            type: type.code,
            date: day,
            position: position,
            milliunits: quantity.milliunits,
            invoiceNumber: Value(invoice == '' ? null : invoice),
          ),
        );
  });

  Future<void> _requireCompany(String companyId) async {
    final company =
        await (_db.select(_db.companies)
              ..where((t) => t.id.equals(companyId) & t.deletedAt.isNull()))
            .getSingleOrNull();
    final module =
        await (_db.select(_db.companyModules)..where(
              (t) =>
                  t.companyId.equals(companyId) &
                  t.moduleType.equals(ModuleType.controlledProducts.code) &
                  t.enabled.equals(true) &
                  t.deletedAt.isNull(),
            ))
            .getSingleOrNull();
    if (company == null || module == null) {
      throw const ControlledProductException(
        ControlledProductFailure.unavailable,
      );
    }
  }

  Future<ControlledProductRow> _requireProduct(
    String companyId,
    String productId,
  ) async {
    await _requireCompany(companyId);
    final row =
        await (_db.select(_db.controlledProducts)..where(
              (t) =>
                  t.companyId.equals(companyId) &
                  t.id.equals(productId) &
                  t.deletedAt.isNull(),
            ))
            .getSingleOrNull();
    if (row == null) {
      throw const ControlledProductException(
        ControlledProductFailure.unavailable,
      );
    }
    return row;
  }
}
