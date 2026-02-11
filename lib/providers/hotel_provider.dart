import 'package:flutter/material.dart';
import '../models/hotel.dart';
import '../services/api_service.dart';

class HotelProvider with ChangeNotifier {
  List<Hotel> hotels = [];
  List<Hotel> filteredHotels = [];

  bool isLoading = false;

  // 🔍 Filtres
  String searchText = "";
  String selectedCity = "Toutes";
  double minRating = 0;
  double maxPrice = 5000;

  Future<void> fetchHotels() async {
    isLoading = true;
    notifyListeners();

    final data = await ApiService().getHotels();
    hotels = data.map((e) => Hotel.fromJson(e)).toList();
    filteredHotels = hotels;

    isLoading = false;
    notifyListeners();
  }

  // 🔍 Appliquer les filtres
  void applyFilters() {
    filteredHotels = hotels.where((hotel) {
      final q = searchText.trim().toLowerCase();

      // search matches name OR city
      final matchesSearch = q.isEmpty
        ? true
        : (hotel.name.toLowerCase().contains(q) || hotel.city.toLowerCase().contains(q));

      // city filter (trim + case insensitive)
      final matchesCity = selectedCity.trim().toLowerCase() == "toutes"
        ? true
        : hotel.city.trim().toLowerCase() == selectedCity.trim().toLowerCase();

      final matchesRating = (hotel.rating ?? 0) >= minRating;

      // ensure price comparison works whether hotel.price is int or double
      final hotelPrice = hotel.price is int ? (hotel.price as int).toDouble() : (hotel.price as double);
      final matchesPrice = hotelPrice <= maxPrice;

      return matchesSearch && matchesCity && matchesRating && matchesPrice;
    }).toList();

    notifyListeners();
  }

  void updateSearchText(String value) {
    searchText = value;
    applyFilters();
  }

  void updateCity(String city) {
    selectedCity = city;
    applyFilters();
  }

  void updateRating(double rating) {
    minRating = rating;
    applyFilters();
  }

  void updateMaxPrice(double price) {
    maxPrice = price;
    applyFilters();
  }
}
