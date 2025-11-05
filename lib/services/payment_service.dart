import 'dart:async';
import 'dart:js' as js;
import 'package:flutter/foundation.dart';

/// PaymentService contains a small wrapper to call Razorpay Checkout via JS interop on web.
class PaymentService {
  /// amount is in paise (for INR) when sending to Razorpay via web checkout.
  Future<bool> startRazorpayCheckout({
    required int amount,
    required String email,
    required String name,
  }) async {
    if (kIsWeb) {
      try {
        // Expect that the host's web/index.html includes Razorpay checkout script.
        // Configure options (replace key with your test key in web/index.html or here):
        final options = js.JsObject.jsify({
          'key': 'rzp_test_your_test_key', // TODO: replace
          'amount': amount,
          'currency': 'INR',
          'name': name,
          'description': 'ShopEase Order (Test)',
          'handler': (js.JsObject resp) {
            // This will be called by Razorpay after successful payment.
            // We cannot complete Dart Future here directly; instead signal success via window.postMessage in real integration or adapt with callback registration.
          },
        });
        final razor = js.context.callMethod('Razorpay', [options]);
        razor.callMethod('open');
        // Since JS callback can't easily return a Future here without additional setup, return true as optimistic test behavior.
        return true;
      } catch (e) {
        return false;
      }
    } else {
      // Non-web: simulate test payment
      await Future.delayed(const Duration(seconds: 1));
      return true;
    }
  }
}
