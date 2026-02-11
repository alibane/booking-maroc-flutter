import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

// Optional local data import for development / offline use
import '../data/hotels_data.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<List<dynamic>> getHotels({bool useLocal = false}) async {
    // If useLocal is set or we're in debug mode, use the local dataset
    if (useLocal || kDebugMode) {
      return hotelsData.map((h) => h.toJson()).toList();
    }

    final response = await _dio.get("https://dummyjson.com/products");
    return response.data["products"];
  }
}
