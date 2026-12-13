import 'package:flutter/material.dart';
import '../models/product.dart';

/// Basit sepet simülasyonu
final cart = ValueNotifier<List<Product>>([]);

void addToCart(Product product) => cart.value = [...cart.value, product];

void removeFromCart(int index) =>
    cart.value = [...cart.value]..removeAt(index);
