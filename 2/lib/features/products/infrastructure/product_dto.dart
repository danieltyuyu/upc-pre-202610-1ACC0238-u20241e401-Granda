class ProductDto {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final String category;
  final double rating;
  final int stock;

  const ProductDto({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
    required this.stock,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id:
          json['id'] is int
              ? json['id'] as int
              : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      title: (json['title'] ?? '').toString(),
      price:
          json['price'] is num
              ? (json['price'] as num).toDouble()
              : double.tryParse(json['price']?.toString() ?? '') ?? 0.0,
      description: (json['description'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
      rating:
          json['rating'] is num
              ? (json['rating'] as num).toDouble()
              : double.tryParse(json['rating']?.toString() ?? '') ?? 0.0,
      stock:
          json['stock'] is int
              ? json['stock'] as int
              : int.tryParse(json['stock']?.toString() ?? '') ?? 0,
    );
  }
}
