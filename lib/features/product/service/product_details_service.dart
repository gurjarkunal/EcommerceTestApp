import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../home/model/product_model.dart';

class ProductDetailsService {
  static const String _baseUrl = 'https://fakestoreapi.com/products';

  Future<ProductModel> getProductDetails(int productId) async {
    final response = await http.get(Uri.parse('$_baseUrl/$productId'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load product details');
    }

    return ProductModel.fromJson(jsonDecode(response.body));
  }
}
