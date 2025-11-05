import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

/// ProductService attempts to fetch from Firestore if configured.
/// If Firestore is not configured or fetch fails, it falls back to local sample JSON.
class ProductService {
  // TODO: Replace with Firestore queries when Firebase is configured.

  Future<List<Product>> fetchProducts() async {
    try {
      // Attempt to load from Firestore (placeholder)
      // If Firestore isn't configured, this will throw and fallback will run.
      throw Exception('Firestore not configured - using sample data');
    } catch (_) {
      final raw = await rootBundle.loadString('assets/sample_products.json');
      final list = json.decode(raw) as List<dynamic>;
      return list
          .map((e) => Product.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    }
  }
}
