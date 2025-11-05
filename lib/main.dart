import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'utils/constants.dart';
import 'services/auth_service.dart';
import 'services/cart_service.dart';
import 'services/product_service.dart';
import 'pages/home_page.dart';
import 'pages/product_details_page.dart';
import 'pages/cart_page.dart';
import 'pages/checkout_page.dart';
import 'pages/auth_page.dart';
import 'pages/admin_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ShopEaseApp());
}

class ShopEaseApp extends StatelessWidget {
  const ShopEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => CartService()),
        Provider(create: (_) => ProductService()),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          textTheme: GoogleFonts.poppinsTextTheme(),
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        ),
        routes: {
          '/': (_) => const HomePage(),
          '/product': (_) => const ProductDetailsPage(),
          '/cart': (_) => const CartPage(),
          '/checkout': (_) => const CheckoutPage(),
          '/auth': (_) => const AuthPage(),
          '/admin': (_) => const AdminPage(),
        },
      ),
    );
  }
}
