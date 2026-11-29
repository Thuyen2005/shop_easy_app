/// Model luu thong tin san pham lay tu DummyJSON
class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final String thumbnail;
  final List<String> images;
  final double price;
  final double discountPercentage;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.description,
    this.category = '',
    required this.thumbnail,
    required this.images,
    required this.price,
    required this.discountPercentage,
    required this.rating,
  });

  // Ham convert tu JSON cua server sang doi tuong Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      thumbnail: json['thumbnail'] as String? ?? '',
      // Lay mang link anh
      images: json['images'] != null
          ? List<String>.from(json['images'])
          : [],
      // Ep kieu num sang double tranh loi int/double
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      discountPercentage:
          (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
