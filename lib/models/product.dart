class Product {
  final String id;
  final String name;
  final double price;
  final String category;
  final String image;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.image,
    required this.description,
  });

  factory Product.fromMap(Map<String, dynamic> m) => Product(
    id: m['id'] ?? m['docId'] ?? '',
    name: m['name'] ?? '',
    price: (m['price'] is num)
        ? (m['price'] as num).toDouble()
        : double.tryParse(m['price'].toString()) ?? 0.0,
    category: m['category'] ?? 'General',
    image: m['image'] ?? '',
    description: m['description'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'price': price,
    'category': category,
    'image': image,
    'description': description,
  };
}
