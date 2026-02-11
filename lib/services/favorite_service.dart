// lib/services/favorite_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class FavoriteService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> toggleFavorite({
    required String userId,
    required String hotelId,
    required Map<String, dynamic> hotelData,
  }) async {
    final doc = _db
        .collection("users")
        .doc(userId)
        .collection("favorites")
        .doc(hotelId);

    final exists = (await doc.get()).exists;

    if (exists) {
      await doc.delete();
    } else {
      await doc.set(hotelData);
    }
  }

  Stream<List<Map<String, dynamic>>> getFavorites(String userId) {
    return _db
        .collection("users")
        .doc(userId)
        .collection("favorites")
        .snapshots()
        .map((snap) =>
            snap.docs.map((doc) => {...doc.data(), "id": doc.id}).toList());
  }

  Future<bool> isFavorite(String userId, String hotelId) async {
    final doc = await _db
        .collection("users")
        .doc(userId)
        .collection("favorites")
        .doc(hotelId)
        .get();
    return doc.exists;
  }
}
