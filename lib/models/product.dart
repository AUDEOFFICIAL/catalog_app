class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imagePath,
    required this.description,
  });

  final String id;
  final String name;
  final double price;
  final String category;
  final String imagePath;
  final String description;

  String get priceLabel {
    final parts = price.toStringAsFixed(2).split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );
    return '₱$whole.${parts[1]}';
  }
}
