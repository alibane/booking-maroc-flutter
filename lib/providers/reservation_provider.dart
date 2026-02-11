// lib/providers/reservation_provider.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/reservation.dart';
import '../services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReservationProvider with ChangeNotifier {
  final FirestoreService _firestore = FirestoreService();
  bool isLoading = false;
  String? lastReservationId;
  String? errorMessage;

  Future<bool> makeReservation({
    required String hotelId,
    required String hotelName,
    required DateTime startDate,
    required DateTime endDate,
    required int guests,
    required double totalPrice,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      errorMessage = "Utilisateur non connecté.";
      notifyListeners();
      return false;
    }

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final reservation = Reservation(
        id: '',
        userId: user.uid,
        hotelId: hotelId,
        hotelName: hotelName,
        startDate: startDate,
        endDate: endDate,
        guests: guests,
        totalPrice: totalPrice,
        createdAt: Timestamp.now(),
      );

      final id = await _firestore.saveReservation(reservation);
      lastReservationId = id;

      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
