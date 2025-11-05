import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/cart_service.dart';
import '../widgets/nav_bar.dart';
import '../widgets/footer.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartService>(context);
    return Scaffold(
      appBar: const NavBar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text('Your Cart', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: cart.items.length,
                itemBuilder: (_, i) {
                  final it = cart.items[i];
                  return ListTile(
                    leading: Image.network(
                      it.product.image,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 64,
                          height: 64,
                          color: Colors.grey[300],
                          child: const Icon(Icons.image_not_supported),
                        );
                      },
                    ),
                    title: Text(it.product.name),
                    subtitle: Text(
                      '\$${it.product.price.toStringAsFixed(2)} x ${it.qty}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () =>
                              cart.updateQty(it.product.id, it.qty - 1),
                          icon: const Icon(Icons.remove),
                        ),
                        IconButton(
                          onPressed: () =>
                              cart.updateQty(it.product.id, it.qty + 1),
                          icon: const Icon(Icons.add),
                        ),
                        IconButton(
                          onPressed: () => cart.remove(it.product.id),
                          icon: const Icon(Icons.delete_forever),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Subtotal: \$${cart.subtotal.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/checkout'),
              child: const Text('Proceed to Checkout'),
            ),
            const SizedBox(height: 20),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
