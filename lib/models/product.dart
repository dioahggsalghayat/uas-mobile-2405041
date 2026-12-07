class Product {
  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    this.imageUrl = '',
  });

  final String id;
  String name;
  String category;
  int price;
  String description;
  String imageUrl;
}
