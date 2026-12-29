import '../models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> searchProducts(String query, {String? category});
  Future<void> addProduct(ProductModel product);
  Future<void> markAsSold(String productId);
  Future<void> clearAll();
}