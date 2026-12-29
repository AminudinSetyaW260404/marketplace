import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final String id;
  final String sellerId;
  final String sellerName;
  final bool isSellerVerified;
  final String title;
  final String category;
  final double price;
  final String condition;
  final String campusLocation;
  final bool isSold;

  const ProductModel({
    required this.id,
    required this.sellerId,
    required this.sellerName,
    required this.isSellerVerified,
    required this.title,
    required this.category,
    required this.price,
    required this.condition,
    required this.campusLocation,
    this.isSold = false,
  });

  Map<String, Object?> toMap() => {
    'id': id,
    'seller_id': sellerId,
    'seller_name': sellerName,
    'is_seller_verified': isSellerVerified ? 1 : 0,
    'title': title,
    'category': category,
    'price': price,
    'condition': condition,
    'campus_location': campusLocation,
    'is_sold': isSold ? 1 : 0,
  };

  factory ProductModel.fromMap(Map<String, Object?> map) => ProductModel(
    id: map['id'] as String,
    sellerId: map['seller_id'] as String,
    sellerName: map['seller_name'] as String,
    isSellerVerified: (map['is_seller_verified'] as int) == 1,
    title: map['title'] as String,
    category: map['category'] as String,
    price: (map['price'] as num).toDouble(),
    condition: map['condition'] as String,
    campusLocation: map['campus_location'] as String,
    isSold: (map['is_sold'] as int) == 1,
  );

  static ProductModel sample() => const ProductModel(
    id: 'sample-001',
    sellerId: '2200016151',
    sellerName: 'Aminuddin Setwa',
    isSellerVerified: true,
    title: 'Buku Algoritma',
    category: 'Buku Kuliah',
    price: 50000,
    condition: 'Bekas - Mulus',
    campusLocation: 'Kampus 4 UAD',
  );

  @override
  List<Object?> get props => [
    id,
    sellerId,
    sellerName,
    isSellerVerified,
    title,
    category,
    price,
    condition,
    campusLocation,
    isSold,
  ];
}