import 'package:flutter/material.dart';

class Category {
  final String label;
  final int count;

  const Category({required this.label, required this.count});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(label: json['label'] ?? '', count: json['count'] ?? 0);
  }

  // Get icon based on category label
  IconData get icon {
    switch (label.toLowerCase()) {
      case 'beverages':
        return Icons.coffee_outlined;
      case 'foods':
        return Icons.lunch_dining_rounded;
      case 'pizza':
        return Icons.local_pizza_outlined;
      case 'dessert':
        return Icons.icecream_outlined;
      default:
        return Icons.category_outlined;
    }
  }
}
