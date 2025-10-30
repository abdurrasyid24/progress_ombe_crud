import 'package:flutter/material.dart';
import 'blog_screen.dart';
import 'my_orders_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ombe')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Ombe',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: const Text('Home'),
              selected: _selectedIndex == 0,
              onTap: () {
                _onItemTapped(0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('My Orders'),
              selected: _selectedIndex == 1,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyOrdersScreen(),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Blog'),
              selected: _selectedIndex == 2,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BlogScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(
            'Espresso',
            '3.99',
            'https://upload.wikimedia.org/wikipedia/commons/4/41/Espresso_BW_1.jpg',
          ),
          _buildMenuItem(
            'Cappuccino',
            '4.99',
            'https://upload.wikimedia.org/wikipedia/commons/4/41/Espresso_BW_1.jpg',
          ),
          _buildMenuItem(
            'Latte',
            '4.49',
            'https://upload.wikimedia.org/wikipedia/commons/4/41/Espresso_BW_1.jpg',
          ),
          _buildMenuItem(
            'Mocha',
            '5.49',
            'https://upload.wikimedia.org/wikipedia/commons/4/41/Espresso_BW_1.jpg',
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(String name, String price, String imageUrl) {
    return Card(
      child: Column(
        children: [
          Expanded(child: Image.network(imageUrl, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('\$$price'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
