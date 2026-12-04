import '../models/product_model.dart';
import 'product_repository.dart';

class InMemoryProductRepository implements ProductRepository {
  final List<ProductModel> _products = [
    const ProductModel(
      id: 'prod-001',
      sellerId: '2200016151',
      sellerName: 'Aminuddin Setwa',
      isSellerVerified: true,
      title: 'Buku Rekayasa Perangkat Lunak - Pressman',
      category: 'Buku Kuliah',
      price: 65000,
      condition: 'Bekas - Mulus 90%',
      campusLocation: 'Kampus 4 UAD',
    ),
    const ProductModel(
      id: 'prod-002',
      sellerId: '2200016023',
      sellerName: 'Candra Valentino',
      isSellerVerified: true,
      title: 'Meja Lipat Belajar Kayu Portable',
      category: 'Perlengkapan Kos',
      price: 45000,
      condition: 'Bekas - Layak Pakai',
      campusLocation: 'Kampus 3 UAD',
    ),
  ];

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
}