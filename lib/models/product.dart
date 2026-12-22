class Product {
  final String id;
  final String name;
  final double price;
  final String description;
  final String story;
  final String image; // "assets/..." or "https://..."
  final String category;
  final String city; // the city in Gaza that inspired this product

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.story,
    required this.image,
    required this.category,
    required this.city,
  });

  factory Product.fromMap(String id, Map<String, dynamic> data) => Product(
    id: id,
    name: data['name'] ?? '',
    price: (data['price'] ?? 0).toDouble(),
    description: data['description'] ?? '',
    story: data['story'] ?? '',
    image: data['image'] ?? '',
    category: data['category'] ?? '',
    city: data['city'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'name': name,
    'price': price,
    'description': description,
    'story': story,
    'image': image,
    'category': category,
    'city': city,
  };
}

enum ProductSort { name, priceLow, priceHigh }

/// Search, filter and sort. An empty category or city means "all".
List<Product> filterProducts(
  List<Product> products, {
  String search = '',
  String category = '',
  String city = '',
  ProductSort sort = ProductSort.name,
}) {
  final text = search.trim().toLowerCase();
  final result = products
      .where(
        (p) =>
            p.name.toLowerCase().contains(text) &&
            (category.isEmpty || p.category == category) &&
            (city.isEmpty || p.city == city),
      )
      .toList();

  switch (sort) {
    case ProductSort.name:
      result.sort((a, b) => a.name.compareTo(b.name));
    case ProductSort.priceLow:
      result.sort((a, b) => a.price.compareTo(b.price));
    case ProductSort.priceHigh:
      result.sort((a, b) => b.price.compareTo(a.price));
  }
  return result;
}
