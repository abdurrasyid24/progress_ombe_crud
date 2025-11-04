import 'package:flutter/material.dart';
import '../models/order_model.dart';
import 'package:ombe/pages/checkout/tracking_order_page.dart';

class OrderDetailPage extends StatelessWidget {
  final Order order;
  const OrderDetailPage({super.key, required this.order});

  static const Color kGreen = Color(0xFF1E6B4C);
  static const Color kSoftGrey = Color(0xFFF5F5F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Order Detail',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                _getProductImage(order.productName),
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // Product name
            Text(
              order.productName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),

            // Status
            Row(
              children: [
                const Icon(Icons.local_shipping_outlined,
                    color: kGreen, size: 20),
                const SizedBox(width: 8),
                Text(
                  order.status,
                  style: const TextStyle(
                    color: kGreen,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Divider
            const Divider(),

            // Order details
            const SizedBox(height: 10),
            _buildInfoRow('Order ID', order.id.toString()),
            _buildInfoRow('Quantity', '${order.quantity} pcs'),
            _buildInfoRow(
                'Price per Item', '\$${order.price.toStringAsFixed(2)}'),
            _buildInfoRow(
                'Total', '\$${(order.price * order.quantity).toStringAsFixed(2)}'),
            _buildInfoRow('Status', order.status),

            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kSoftGrey,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.location_on_outlined, color: kGreen, size: 24),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Jl. Kenangan No. 21, Sleman, Yogyakarta\n(Estimated delivery: 1-2 days)',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: SizedBox(
          height: 60,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TrackingOrderPage()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
              elevation: 0,
            ),
            child: const Text(
              'TRACK ORDER',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                letterSpacing: 0.2,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15.5,
              color: Colors.black54,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  String _getProductImage(String name) {
    if (name.toLowerCase().contains('lemon')) {
      return 'assets/images/featured_1.jpg';
    } else if (name.toLowerCase().contains('mocha')) {
      return 'assets/images/featured_2.jpg';
    } else if (name.toLowerCase().contains('latte')) {
      return 'assets/images/cup_3.png';
    }
    return 'assets/images/cup_1.png';
  }
}
