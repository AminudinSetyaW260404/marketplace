import 'package:sqflite/sqflite.dart';
import '../models/product_model.dart';
import 'product_repository.dart';

class LocalProductRepository implements ProductRepository {
  LocalProductRepository(this._db);

  final Database _db;

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final rows = await _db.query(
      'products',
      where: 'is_sold = 0',
      orderBy: 'id DESC',
    );
    return rows.map(ProductModel.fromMap).toList();
  }

  @override
  Future<List<ProductModel>> searchProducts(
    String query, {
    String? category,
  }) async {
    final q = query.trim();
    final whereClauses = <String>['is_sold = 0'];
    final whereArgs = <Object?>[];

    if (q.isNotEmpty) {
      whereClauses.add('title LIKE ?');
      whereArgs.add('%$q%');
    }
    if (category != null && category.isNotEmpty && category != 'Semua') {
      whereClauses.add('category = ?');
      whereArgs.add(category);
    }

    final rows = await _db.query(
      'products',
      where: whereClauses.join(' AND '),
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: 'id DESC',
    );
    return rows.map(ProductModel.fromMap).toList();
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    await _db.insert(
      'products',
      product.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> markAsSold(String productId) async {
    await _db.update(
      'products',
      {'is_sold': 1},
      where: 'id = ?',
      whereArgs: [productId],
    );
  }

  @override
  Future<void> clearAll() async {
    await _db.delete('products');
  }
}