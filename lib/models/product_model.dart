class Product {
  final String name;
  final double price;
  final double oldPrice;
  final String imagePath;
  final double rating;
  final int points;

  const Product({
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.imagePath,
    this.rating = 3.8,
    this.points = 50,
  });
}

const List<Product> dummyProducts = [
  Product(
    name: 'Creamy Ice Coffee',
    price: 5.8,
    oldPrice: 9.9,
    imagePath: 'assets/images/cup_1.png',
  ),
  Product(
    name: 'Indonesian Traditional Coffee',
    price: 2.5,
    oldPrice: 5.4,
    imagePath: 'assets/images/cup_2.png',
  ),
  Product(
    name: 'Choco Latte',
    price: 4.2,
    oldPrice: 6.0,
    imagePath: 'assets/images/cup_3.png',
  ),
];
