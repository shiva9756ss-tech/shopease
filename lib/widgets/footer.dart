import 'package:flutter/material.dart';
import '../utils/constants.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[50],
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('${AppStrings.appName} © ${DateTime.now().year}'),
          Row(
            children: [
              TextButton(onPressed: () {}, child: const Text('Contact')),
              TextButton(onPressed: () {}, child: const Text('Privacy')),
            ],
          ),
        ],
      ),
    );
  }
}
