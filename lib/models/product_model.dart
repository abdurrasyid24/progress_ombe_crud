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
    rating: 4.2,
    points: 60,
  ),
  Product(
    name: 'Indonesian Tea',
    price: 2.5,
    oldPrice: 5.4,
    imagePath: 'assets/images/cup_2.png',
    rating: 3.9,
    points: 40,
  ),
  Product(
    name: 'Choco Latte',
    price: 4.2,
    oldPrice: 6.0,
    imagePath: 'assets/images/cup_3.png',
    rating: 4.5,
    points: 55,
  ),
  Product(
    name: 'Vanilla Espresso',
    price: 6.0,
    oldPrice: 8.5,
    imagePath: 'assets/images/cup_3.png',
    rating: 4.0,
    points: 45,
  ),
];


final featuredProducts = [
  Product(
    name: 'Hot Creamy Cappuccino Latte Ombe',
    price: 12.6,
    oldPrice: 15.0,
    imagePath: 'assets/images/featured_1.jpg',
  ),
  Product(
    name: 'Creamy Mocha Ome Coffee',
    price: 11.8,
    oldPrice: 13.0,
    imagePath: 'assets/images/featured_2.jpg',
  ),
];
