import 'package:flutter/material.dart';
import '../utils/constants.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onCartTapped;
  const NavBar({super.key, this.onCartTapped});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: AppColors.background,
      title: Row(
        children: [
          Text(
            AppStrings.appName,
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      actions: [
        TextButton.icon(
          onPressed: () => Navigator.pushNamed(context, '/'),
          icon: const Icon(Icons.home, color: Colors.black54),
          label: const Text('Home', style: TextStyle(color: Colors.black54)),
        ),
        TextButton.icon(
          onPressed: () => Navigator.pushNamed(context, '/admin'),
          icon: const Icon(Icons.dashboard, color: Colors.black54),
          label: const Text('Admin', style: TextStyle(color: Colors.black54)),
        ),
        IconButton(
          onPressed:
              onCartTapped ?? () => Navigator.pushNamed(context, '/cart'),
          icon: const Icon(Icons.shopping_cart, color: Colors.black54),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
