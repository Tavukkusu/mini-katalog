import 'package:flutter/material.dart';
import '../data/cart.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(height: 280, child: ProductImage(product.image)),
          const SizedBox(height: 16),
          Text(product.title, style: Theme.of(context).textTheme.headlineSmall),
          Text(product.tagline),
          const SizedBox(height: 16),
          Text('Açıklama', style: Theme.of(context).textTheme.titleMedium),
          Text(product.description),
          const SizedBox(height: 16),
          Text('\$${product.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleLarge),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () {
              addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sepete eklendi')),
              );
            },
            child: const Text('Sepete Ekle'),
          ),
        ),
      ),
    );
  }
}
