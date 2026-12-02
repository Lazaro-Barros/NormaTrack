import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/id_generator.dart';
import '../../companies/domain/authority.dart';
import '../../companies/domain/module_type.dart';
import '../domain/controlled_product.dart';
import '../domain/controlled_product_repository.dart';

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
    await _requireProduct(companyId, productId);
    final data = input.normalized();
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
