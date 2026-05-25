import 'dart:convert';
import 'package:http/http.dart' as http;

import 'product_model.dart';

class ProductService {
  Future<List<ProductModel>> search(String title) async {
    if (title.isEmpty) {
      return [];
    }

    try {
      final uri = Uri.https('dummyjson.com', '/products/search', {
        'q': title,
      });
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final products = body is Map<String, dynamic> ? body['products'] : body;
        if (products is List) {
          return products
              .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }
      throw Exception('Error status code: ${response.statusCode}');
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<List<ProductModel>> readApiData() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final products = body is Map<String, dynamic> ? body['products'] : body;
        if (products is List) {
          return products
              .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }
      throw Exception('Error status code: ${response.statusCode}');
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}