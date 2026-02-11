// lib/screens/favorites/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/favorite_provider.dart';
import '../../screens/details/hotel_detail_screen.dart';
import '../../models/hotel.dart';
import '../../utils/image_utils.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color beige = Color(0xFFF5E9D3);
    const Color marron = Color(0xFF8B5E3C);

    final provider = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      backgroundColor: beige,
      appBar: AppBar(
        backgroundColor: beige,
        elevation: 0,
        title: const Text(
          "Mes favoris ❤️",
          style: TextStyle(
            color: marron,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.favorites.isEmpty
              ? const Center(
                  child: Text(
                    "Aucun favori pour le moment ❤️",
                    style: TextStyle(fontSize: 18, color: Colors.black54),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.favorites.length,
                  itemBuilder: (context, i) {
                    final h = provider.favorites[i];

                    final hotel = Hotel(
                      id: h["id"],
                      name: h["name"],
                      city: h["city"],
                      imageUrl: h["imageUrl"],
                      rating: (h["rating"] ?? 0).toDouble(),
                      price: (h["price"] ?? 0).toDouble(),
                      description: h["description"] ?? "Aucune description disponible",
                    );

                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => HotelDetailScreen(hotel: hotel),
                        ),
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(16),
                              ),
                              child: Image.network(
                                buildNetworkUrl(h["imageUrl"] ?? ''),
                                height: 160,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stack) => Container(
                                  height: 160,
                                  width: double.infinity,
                                  color: Colors.grey.shade200,
                                  child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                                ),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    h["name"],
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: marron,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(h["city"], style: const TextStyle(color: Colors.grey)),
                                  const SizedBox(height: 6),
                                  Text(
                                    "${h["price"]} DH / nuit",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
