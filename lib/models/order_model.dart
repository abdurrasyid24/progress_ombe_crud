class Order {
  final String id;
  final String productName;
  final double price;
  final int quantity;
  final DateTime orderDate;
  final String status;

  Order({
    required this.id,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.orderDate,
    required this.status,
  });
}

// Dummy Data
List<Order> dummyOrders = [
  Order(
    id: '1',
    productName: 'Espresso',
    price: 3.99,
    quantity: 2,
    orderDate: DateTime(2025, 10, 25),
    status: 'Completed',
  ),
  Order(
    id: '2',
    productName: 'Cappuccino',
    price: 4.99,
    quantity: 1,
    orderDate: DateTime(2025, 10, 26),
    status: 'Processing',
  ),
];
