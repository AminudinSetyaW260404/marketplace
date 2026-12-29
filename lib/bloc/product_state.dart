import 'package:equatable/equatable.dart';
import '../models/product_model.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductLoading extends ProductState {
  const ProductLoading();
}

class ProductLoaded extends ProductState {
  const ProductLoaded(this.items);

  final List<ProductModel> items;

  @override
  List<Object?> get props => [items];
}

class ProductFailure extends ProductState {
  const ProductFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}