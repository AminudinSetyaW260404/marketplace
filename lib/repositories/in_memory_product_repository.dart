import '../models/product_model.dart';
import 'product_repository.dart';

class InMemoryProductRepository implements ProductRepository {
  InMemoryProductRepository([List<ProductModel>? initialItems])
      : _products = List.of(initialItems ?? []);

  final List<ProductModel> _products;

  @override
  Future<List<ProductModel>> getAllProducts() async {
    return _products.where((item) => !item.isSold).toList();
  }

  @override
  Future<List<ProductModel>> searchProducts(
    String query, {
    String? category,
  }) async {
    return _products.where((item) {
      final matchesQuery =
          item.title.toLowerCase().contains(query.toLowerCase());
      final matchesCategory =
          category == null || category.isEmpty || item.category == category;
      return !item.isSold && matchesQuery && matchesCategory;
    }).toList();
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    _products.add(product);
  }

  @override
  Future<void> markAsSold(String productId) async {
    final index = _products.indexWhere((item) => item.id == productId);
    if (index != -1) {
      final old = _products[index];
      _products[index] = ProductModel(
        id: old.id,
        sellerId: old.sellerId,
        sellerName: old.sellerName,
        isSellerVerified: old.isSellerVerified,
        title: old.title,
        category: old.category,
        price: old.price,
        condition: old.condition,
        campusLocation: old.campusLocation,
        isSold: true,
      );
    }
  }

  @override
  Future<void> clearAll() async {
    _products.clear();
  }
}