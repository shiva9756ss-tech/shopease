import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/nav_bar.dart';
import '../widgets/footer.dart';
import '../services/cart_service.dart';
import '../services/payment_service.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _email = '';
  bool _processing = false;

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartService>(context);
    return Scaffold(
      appBar: const NavBar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text('Checkout', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Full name'),
                    onSaved: (v) => _name = v ?? '',
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Email'),
                    onSaved: (v) => _email = v ?? '',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('Order Summary: \$${cart.subtotal.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _processing
                  ? null
                  : () async {
                      _formKey.currentState!.save();
                      setState(() => _processing = true);
                      final res = await PaymentService().startRazorpayCheckout(
                        amount: (cart.subtotal * 100).toInt(),
                        email: _email,
                        name: _name,
                      );
                      setState(() => _processing = false);
                      final sn = ScaffoldMessenger.of(context);
                      if (res) {
                        sn.showSnackBar(
                          const SnackBar(
                            content: Text('Payment successful (test mode)'),
                          ),
                        );
                        cart.clear();
                        Navigator.pushNamed(context, '/');
                      } else {
                        sn.showSnackBar(
                          const SnackBar(
                            content: Text('Payment failed / cancelled'),
                          ),
                        );
                      }
                    },
              child: _processing
                  ? const CircularProgressIndicator()
                  : const Text('Pay (Razorpay Test)'),
            ),
            const SizedBox(height: 30),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
