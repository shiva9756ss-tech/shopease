import 'package:flutter/foundation.dart';

/// Simple AuthService scaffold. Replace with FirebaseAuth integration.
class AuthService extends ChangeNotifier {
  String? _userEmail;

  String? get userEmail => _userEmail;

  bool get isLoggedIn => _userEmail != null;

  Future<void> signIn(String email, String password) async {
    // TODO: integrate FirebaseAuth. For now, simulate a successful login.
    await Future.delayed(const Duration(milliseconds: 400));
    _userEmail = email;
    notifyListeners();
  }

  Future<void> signUp(String email, String password) async {
    // TODO: integrate FirebaseAuth createUserWithEmailAndPassword
    await Future.delayed(const Duration(milliseconds: 400));
    _userEmail = email;
    notifyListeners();
  }

  Future<void> signOut() async {
    _userEmail = null;
    notifyListeners();
  }
}
