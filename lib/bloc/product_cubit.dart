import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._repo) : super(const ProductLoading());

  final ProductRepository _repo;

  Future<void> load() async {
    emit(const ProductLoading());
    try {
      final items = await _repo.getAllProducts();
      emit(ProductLoaded(items));
    } catch (_) {
      emit(const ProductFailure('Gagal memuat data produk'));
    }
  }

  Future<void> add(ProductModel product) async {
    try {
      await _repo.addProduct(product);
      await load();
    } catch (_) {
      emit(const ProductFailure('Gagal menyimpan produk'));
    }
  }

  Future<void> markAsSold(String productId) async {
    try {
      await _repo.markAsSold(productId);
      await load();
    } catch (_) {
      emit(const ProductFailure('Gagal memperbarui status produk'));
    }
  }

  Future<void> clearAll() async {
    try {
      await _repo.clearAll();
      await load();
    } catch (_) {
      emit(const ProductFailure('Gagal menghapus semua data'));
    }
  }
}