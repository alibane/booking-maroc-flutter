// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import '../config/google_client.dart';


class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Stream pour écouter les changements de l'utilisateur
  Stream<User?> get userStream => _auth.authStateChanges();

  // -----------------------------
  // EMAIL & PASSWORD (déjà en place)
  // -----------------------------
  Future<User?> register(String email, String password) async {
    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return userCredential.user;
  }

  Future<User?> login(String email, String password) async {
    final userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return userCredential.user;
  }

  // -----------------------------
  // GOOGLE SIGN-IN
  // -----------------------------
  Future<User?> loginWithGoogle() async {
    try {
      // Use an explicit web client id when running on web. Put your
      // web OAuth client id in `lib/config/google_client.dart`.
      final GoogleSignIn googleSignIn = kIsWeb
          ? GoogleSignIn(clientId: googleWebClientId)
          : GoogleSignIn();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null; // utilisateur a annulé

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Debug: print whether tokens are present (do not log full tokens in prod)
      try {
        // ignore: avoid_print
        print('googleAuth.accessToken present: ${googleAuth.accessToken != null}');
        // ignore: avoid_print
        print('googleAuth.idToken present: ${googleAuth.idToken != null}');
      } catch (_) {}

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      return userCredential.user;
    } catch (e) {
      // Log detailed error for debugging and return null to caller
      // so AuthProvider can handle the failure gracefully.
      // Print stacktrace if available.
      try {
        // ignore: avoid_print
        print('loginWithGoogle error: ${e.toString()}');
      } catch (_) {}
      return null;
    }
  }

  // -----------------------------
  // LOGIN PAR TÉLÉPHONE (SMS)
  // -----------------------------

  // Étape 1 → Envoi du SMS
  Future<void> sendSmsCode({
    required String phoneNumber,
    required Function(String verificationId) codeSent,
    required Function(String message) onError,
  }) async {
    // Debug: show that verifyPhoneNumber is starting
    try {
      // ignore: avoid_print
      print('========== AuthService.sendSmsCode START ==========');
      // ignore: avoid_print
      print('Phone number: $phoneNumber');
      // ignore: avoid_print
      print('App ID: ${_auth.app.options.appId}');
      // ignore: avoid_print
      print('Project ID: ${_auth.app.options.projectId}');

      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        timeout: const Duration(seconds: 60),

        verificationCompleted: (PhoneAuthCredential credential) async {
          // ignore: avoid_print
          print('✓ AuthService.sendSmsCode: verificationCompleted');
          await _auth.signInWithCredential(credential);
        },

        verificationFailed: (FirebaseAuthException e) {
          // Log and forward a helpful message
          final msg = e.message ?? 'Erreur inconnue';
          // ignore: avoid_print
          print('✗ AuthService.sendSmsCode verificationFailed:');
          // ignore: avoid_print
          print('  Code: ${e.code}');
          // ignore: avoid_print
          print('  Message: $msg');
          onError(msg);
        },

        codeSent: (String verificationId, int? resendToken) {
          // ignore: avoid_print
          print('✓ AuthService.sendSmsCode codeSent:');
          // ignore: avoid_print
          print('  verificationId: $verificationId');
          // ignore: avoid_print
          print('  resendToken: $resendToken');
          codeSent(verificationId);
        },

        codeAutoRetrievalTimeout: (String verificationId) {
          // ignore: avoid_print
          print('⏱ AuthService.sendSmsCode codeAutoRetrievalTimeout: $verificationId');
        },
      );
      // ignore: avoid_print
      print('========== AuthService.sendSmsCode INITIATED ==========');
    } catch (e) {
      // Catch unexpected errors
      // ignore: avoid_print
      print('✗ AuthService.sendSmsCode exception: ${e.toString()}');
      onError(e.toString());
    }
  }

  // Étape 2 → Vérifier le code SMS
  Future<User?> confirmSmsCode(
      String verificationId, String smsCode) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    final userCredential =
        await _auth.signInWithCredential(credential);

    return userCredential.user;
  }

 
  // -----------------------------
  // DÉCONNEXION
  // -----------------------------
  Future<void> logout() async {
    try {
      // Attempt to sign out from Google (may fail on web if not signed in via Google)
      try {
        await GoogleSignIn().signOut();
      } catch (e) {
        // ignore: avoid_print
        print('GoogleSignIn.signOut error (may be normal if not signed in via Google): $e');
      }
      
      // Sign out from Firebase
      await _auth.signOut();
      // ignore: avoid_print
      print('✓ Logout successful');
    } catch (e) {
      // ignore: avoid_print
      print('✗ Logout error: $e');
      rethrow;
    }
  }
}
