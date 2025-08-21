import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? user;

  AuthViewModel() {
    // Dengarkan perubahan status user login
    _authService.userChanges.listen((userData) {
      user = userData;
      notifyListeners();
    });
  }

  // Login dengan email & password
  Future<void> login(String email, String password) async {
    try {
      await _authService.login(email, password);
    } catch (e) {
      throw Exception("Login gagal: ${e.toString()}");
    }
  }

  // Registrasi dengan email & password
  Future<void> register(String email, String password) async {
    try {
      await _authService.register(email, password);
    } catch (e) {
      throw Exception("Registrasi gagal: ${e.toString()}");
    }
  }

  // Logout
  Future<void> logout() async {
    await _authService.logout();
  }

  // Login dengan Google (Gmail)
  Future<void> loginWithGoogle() async {
    try {
      await _authService.signInWithGoogle();
    } catch (e) {
      throw Exception("Login Google gagal: ${e.toString()}");
    }
  }
}
