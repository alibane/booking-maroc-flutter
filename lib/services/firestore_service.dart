// lib/services/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/reservation.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Enregistre une réservation dans la collection `reservations`
  Future<String> saveReservation(Reservation reservation) async {
    final docRef = await _db.collection('reservations').add(reservation.toMap());
    return docRef.id;
  }

  /// Récupère les réservations d'un utilisateur (utile plus tard)
  Stream<List<Reservation>> streamReservationsForUser(String userId) {
    return _db
        .collection('reservations')
        .where('userId', isEqualTo: userId)
        // Removed orderBy to avoid needing a composite index
        // Sorting can be done client-side if needed
        .snapshots()
        .map((snap) {
          final reservations = snap.docs.map((d) => Reservation.fromDoc(d)).toList();
          // Sort client-side by createdAt descending
          reservations.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return reservations;
        });
  }
}