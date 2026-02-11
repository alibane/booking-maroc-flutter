// lib/providers/favorite_provider.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/favorite_service.dart';

class FavoriteProvider with ChangeNotifier {
  final FavoriteService _service = FavoriteService();
  List<Map<String, dynamic>> favorites = [];
  bool isLoading = true;

  void loadFavorites() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    _service.getFavorites(user.uid).listen((data) {
      favorites = data;
      isLoading = false;
      notifyListeners();
    });
  }

  bool isFavorite(String hotelId) {
    return favorites.any((fav) => fav["id"] == hotelId);
  }

  Future<void> toggleFavorite(Map<String, dynamic> hotel) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await _service.toggleFavorite(
      userId: user.uid,
      hotelId: hotel["id"],
      hotelData: hotel,
    );
  }
}
