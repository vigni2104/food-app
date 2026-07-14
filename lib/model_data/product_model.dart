class ProductModel {
  final int id;
  final String title;
  final String description;
  final String brand;
  final String image;
  final double price;
  final double rating;
  int stock;
  int quantity;
  bool isFavorite;


  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.brand,
    required this.image,
    required this.price,
    required this.rating,
    this.stock = 0,
    this.quantity = 0,
    this.isFavorite = false,

  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?? 0,
      title: json['title']??'',
      description: json['description']?? '',
      brand: json['brand']??'Unknown',
      image: json['thumbnail']??'',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'] ?? 0,

    );
  }
}
