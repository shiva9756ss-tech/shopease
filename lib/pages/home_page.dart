import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/product_service.dart';
import '../models/product.dart';
import '../widgets/nav_bar.dart';
import '../widgets/product_card.dart';
import '../widgets/footer.dart';
import '../services/cart_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> _products = [];
  String _search = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final svc = Provider.of<ProductService>(context, listen: false);
    final p = await svc.fetchProducts();
    setState(() => _products = p);
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartService>(context);
    final filtered = _products
        .where((p) => p.name.toLowerCase().contains(_search.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: NavBar(onCartTapped: () => Navigator.pushNamed(context, '/cart')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome to ShopEase',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium!
                              .copyWith(color: Colors.black87),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'A minimal, modern storefront for your portfolio.',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: 420,
                          child: TextField(
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.search),
                              hintText: 'Search products...',
                            ),
                            onChanged: (v) => setState(() => _search = v),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Image.network(
                      'https://images.unsplash.com/photo-1523961131990-5ea7c61b2107?q=80&w=1200&auto=format&fit=crop&ixlib=rb-4.0.3&s=3d5e6f7a8b3c2d1e2f3a4b5c6d7e8f9a',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.72,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: filtered.length,
                itemBuilder: (_, i) => ProductCard(
                  product: filtered[i],
                  onAdd: () => cart.add(filtered[i]),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
