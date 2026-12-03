import 'controlled_product.dart';
import 'controlled_product_movement.dart';

abstract interface class ControlledProductRepository {
  Stream<List<ControlledProduct>> watchProducts(String companyId);

  Future<void> createProduct(String companyId, ControlledProductInput input);

  Future<void> updateProduct(
    String companyId,
    String productId,
    ControlledProductInput input,
  );

  Future<void> setArchived(String companyId, String productId, bool archived);

  Stream<List<ControlledProductMovement>> watchMovements(
    String companyId,
    String productId,
  );

  /// O produto identifica a empresa e a unidade/órgão exibidos no formulário.
  Future<void> recordMovement(
    ControlledProduct product, {
    required MovementType type,
    required DateTime date,
    required StockQuantity quantity,
    String? invoiceNumber,
  });
}
