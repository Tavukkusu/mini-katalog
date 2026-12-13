import 'package:flutter/material.dart';
import '../data/cart.dart';
import '../data/product_service.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<List<Product>> products = loadProducts();
  String query = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keşfet'),
        actions: [
          ValueListenableBuilder<List<Product>>(
            valueListenable: cart,
            builder: (context, items, _) => IconButton(
              onPressed: () => Navigator.pushNamed(context, '/cart'),
              icon: Badge(
                label: Text('${items.length}'),
                isLabelVisible: items.isNotEmpty,
                child: const Icon(Icons.shopping_bag_outlined),
              ),
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Ürünler yüklenemedi'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data!
              .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
              .toList();
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              children: [
                TextField(
                  onChanged: (v) => setState(() => query = v),
                  decoration: const InputDecoration(
                    hintText: 'Ürün ara',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset('assets/banner.png'),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: list.isEmpty
                      ? const Center(child: Text('Ürün bulunamadı'))
                      : GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 220,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: list.length,
                          itemBuilder: (_, i) => ProductCard(product: list[i]),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
