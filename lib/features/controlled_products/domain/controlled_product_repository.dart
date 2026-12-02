import 'controlled_product.dart';

abstract interface class ControlledProductRepository {
  Stream<List<ControlledProduct>> watchProducts(String companyId);

  Future<void> createProduct(String companyId, ControlledProductInput input);

  Future<void> updateProduct(
    String companyId,
    String productId,
    ControlledProductInput input,
  );

  Future<void> setArchived(String companyId, String productId, bool archived);
}
