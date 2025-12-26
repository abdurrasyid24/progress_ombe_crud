import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/category_model.dart';

class CategoryService {
  // Get all categories from API
  Future<Map<String, dynamic>> getCategories() async {
    try {
      final response = await http.get(
        Uri.parse(ApiConfig.categories),
        headers: {'Content-Type': 'application/json'},
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        final categories = (data['data'] as List)
            .map((json) => Category.fromJson(json))
            .toList();
        return {'success': true, 'categories': categories};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to load categories',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Error: $e'};
    }
  }
}
