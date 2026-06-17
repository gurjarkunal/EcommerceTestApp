import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/product_model.dart';

class ProductService {
  static const String _productsUrl = 'https://fakestoreapi.com/products';

  Future<List<ProductModel>> getProducts() async {
    final response = await http.get(Uri.parse(_productsUrl));

    if (response.statusCode != 200) {
      throw Exception('Failed to load products');
    }

    final List<dynamic> data = jsonDecode(response.body);
    return data
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
