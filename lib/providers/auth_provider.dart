// lib/providers/auth_provider.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  User? user;
  bool isLoading = false;

  String? verificationId; // pour PhoneAuth

  AuthProvider() {
    // Écouter le changement d’état
    _authService.userStream.listen((u) {
      user = u;
      notifyListeners();
    });
  }

  // -----------------------------
  // LOGIN EMAIL
  // -----------------------------
  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      user = await _authService.login(email, password);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // -----------------------------
  // REGISTER EMAIL
  // -----------------------------
  Future<bool> register(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      user = await _authService.register(email, password);

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // -----------------------------
  // LOGIN GOOGLE
  // -----------------------------
  Future<bool> loginWithGoogle() async {
    try {
      isLoading = true;
      notifyListeners();

      user = await _authService.loginWithGoogle();

      isLoading = false;
      notifyListeners();

      return user != null;
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // -----------------------------
  // LOGIN PAR TÉLÉPHONE (Étape 1)
  // -----------------------------
  Future<bool> sendSmsCode(String phone) async {
    try {
      isLoading = true;
      notifyListeners();

      await _authService.sendSmsCode(
        phoneNumber: phone,
        codeSent: (vId) {
          verificationId = vId;
        },
        onError: (msg) {
          // Log and surface the error for debugging
          // ignore: avoid_print
          print('AuthProvider.sendSmsCode error: $msg');
        },
      );

      isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // -----------------------------
  // CONFIRMATION DU CODE SMS
  // -----------------------------
  Future<bool> confirmSmsCode(String smsCode) async {
    try {
      if (verificationId == null) return false;

      user = await _authService.confirmSmsCode(
        verificationId!,
        smsCode,
      );

      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  // -----------------------------
  // LOGOUT
  // -----------------------------
  Future<void> logout() async {
    try {
      isLoading = true;
      notifyListeners();
      
      await _authService.logout();
      
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      // Re-throw so the caller can show an error message if needed
      rethrow;
    }
  }
}
