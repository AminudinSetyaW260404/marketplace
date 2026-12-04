class ProductModel {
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
}