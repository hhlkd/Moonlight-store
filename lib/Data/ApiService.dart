import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:moonlight_store/Data/products.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  static Future<List<Products>> getAllProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products'));
      if (response.statusCode == 200) {
        return (json.decode(response.body) as List)
            .map((item) => Products.fromJson(item))
            .toList();
      }
      throw Exception('Failed with status: ${response.statusCode}');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<List<Products>> getProductsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/category/$category'),
      );
      if (response.statusCode == 200) {
        return (json.decode(response.body) as List)
            .map((item) => Products.fromJson(item))
            .toList();
      }
      throw Exception('Failed with status: ${response.statusCode}');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
