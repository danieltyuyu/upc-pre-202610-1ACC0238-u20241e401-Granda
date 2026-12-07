class CartItemDto {
  final int productId;
  final String title;
  final double price;
  final String image;
  final String category;
  final int quantity;

  const CartItemDto({
    required this.productId,
    required this.title,
    required this.price,
    required this.image,
    required this.category,
    required this.quantity,
  });

  factory CartItemDto.fromJson(Map<String, dynamic> json) {
    return CartItemDto(
      productId:
          json['productId'] is int
              ? json['productId'] as int
              : int.tryParse(json['productId']?.toString() ?? '') ?? 0,
      title: (json['title'] ?? '').toString(),
      price:
          json['price'] is num
              ? (json['price'] as num).toDouble()
              : double.tryParse(json['price']?.toString() ?? '') ?? 0.0,
      image: (json['image'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
      quantity:
          json['quantity'] is int
              ? json['quantity'] as int
              : int.tryParse(json['quantity']?.toString() ?? '') ?? 0,
    );
  }
}
