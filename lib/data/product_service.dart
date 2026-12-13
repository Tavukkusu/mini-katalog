import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

Future<List<Product>> loadProducts() async {
  final text = await rootBundle.loadString('assets/products.json');
  final data = jsonDecode(text) as Map<String, dynamic>;
  return (data['products'] as List)
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}
