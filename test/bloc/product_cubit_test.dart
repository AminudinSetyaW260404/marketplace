import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marketplace_mahasiswa/bloc/product_cubit.dart';
import 'package:marketplace_mahasiswa/bloc/product_state.dart';
import 'package:marketplace_mahasiswa/models/product_model.dart';
import 'package:marketplace_mahasiswa/repositories/in_memory_product_repository.dart';

void main() {
  final sample = ProductModel.sample();

  blocTest<ProductCubit, ProductState>(
    'FR-01: menambah produk lalu memuat ulang daftar',
    build: () => ProductCubit(InMemoryProductRepository()),
    act: (cubit) => cubit.add(sample),
    expect: () => [
      const ProductLoading(),
      ProductLoaded([sample]),
    ],
  );

  blocTest<ProductCubit, ProductState>(
    'FR-05: menghapus semua data mengembalikan daftar kosong',
    build: () => ProductCubit(InMemoryProductRepository([sample])),
    act: (cubit) => cubit.clearAll(),
    expect: () => [
      const ProductLoading(),
      const ProductLoaded([]),
    ],
  );
}