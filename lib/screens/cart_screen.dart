import 'package:flutter/material.dart';
import '../data/cart.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      body: ValueListenableBuilder<List<Product>>(
        valueListenable: cart,
        builder: (context, items, _) {
          if (items.isEmpty) {
            return const Center(child: Text('Sepetin boş'));
          }
          final total = items.fold<double>(0, (sum, p) => sum + p.price);
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (_, i) => ListTile(
                    leading: SizedBox(
                        width: 56, child: ProductImage(items[i].image)),
                    title: Text(items[i].title),
                    subtitle: Text('\$${items[i].price.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () => removeFromCart(i),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Toplam: \$${total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge),
              ),
            ],
          );
        },
      ),
    );
  }
}
