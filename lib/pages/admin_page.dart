import 'package:flutter/material.dart';

import '../widgets/nav_bar.dart';
import '../widgets/footer.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  // For portfolio/demo: simple admin password gate (replace with Firebase security rules in production)
  bool _authorized = false;
  final _pwd = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavBar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: _authorized
            ? Column(
                children: [
                  Text(
                    'Admin Dashboard',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Product management UI (Add/Edit/Delete) - placeholder for demo.',
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => setState(() => _authorized = false),
                    child: const Text('Logout admin'),
                  ),
                  const SizedBox(height: 24),
                  const Footer(),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 60),
                  const Text(
                    'Admin Login',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: 420,
                    child: TextField(
                      controller: _pwd,
                      decoration: const InputDecoration(
                        labelText: 'Admin password',
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      if (_pwd.text == 'admin123') {
                        setState(() => _authorized = true);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Invalid password (demo)'),
                          ),
                        );
                      }
                    },
                    child: const Text('Login'),
                  ),
                ],
              ),
      ),
    );
  }
}
