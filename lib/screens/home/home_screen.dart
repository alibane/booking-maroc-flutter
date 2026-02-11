import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/hotel_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../models/hotel.dart';
import '../details/hotel_detail_screen.dart';
import '../../utils/image_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Color beige = const Color(0xFFF5E9D3);
  final Color marron = const Color(0xFF8B5E3C);

  @override
  void initState() {
    super.initState();
    // Charger hôtels et favoris
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<HotelProvider>(context, listen: false).fetchHotels();
      Provider.of<FavoriteProvider>(context, listen: false).loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final hotelProvider = Provider.of<HotelProvider>(context);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    final hotels = hotelProvider.filteredHotels;

    return Scaffold(
      backgroundColor: beige,
      appBar: AppBar(
        backgroundColor: beige,
        elevation: 0,
        title: Text(
          "Booking Maroc",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: marron,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.pushNamed(context, "/favorites");
            },
          ),
          IconButton(
            icon: const Icon(Icons.person, color: Colors.brown),
            onPressed: () {
              Navigator.pushNamed(context, "/profile");
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Barre de recherche
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (value) => hotelProvider.updateSearchText(value),
                decoration: const InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Rechercher un hôtel...",
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Text(
                  "Hôtels disponibles",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: marron,
                  ),
                ),

                const Spacer(),

                TextButton.icon(
                  onPressed: () => _openFilters(context),
                  icon: const Icon(Icons.tune, color: Colors.brown),
                  label: const Text("Filtrer", style: TextStyle(color: Colors.brown)),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Loading
            if (hotelProvider.isLoading)
              const Expanded(child: Center(child: CircularProgressIndicator()))

            // Aucun hôtel
            else if (hotels.isEmpty)
              const Expanded(
                child: Center(
                  child: Text(
                    "Aucun hôtel trouvé",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              )

            // Liste d’hôtels
            else
              Expanded(
                child: ListView.builder(
                  itemCount: hotels.length,
                  itemBuilder: (context, i) {
                    final Hotel h = hotels[i];
                    final bool isFav = favoriteProvider.isFavorite(h.id);

                    return Container(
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

                      child: Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => HotelDetailScreen(hotel: h),
                                ),
                              );
                            },

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Image
                                Hero(
                                  tag: h.id,
                                  child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                      child: Image.network(
                                        buildNetworkUrl(h.imageUrl),
                                        height: 180,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stack) => Container(
                                          height: 180,
                                          width: double.infinity,
                                          color: Colors.grey.shade200,
                                          child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
                                        ),
                                      ),
                                    ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        h.name,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: marron,
                                        ),
                                      ),

                                      const SizedBox(height: 4),

                                      Row(
                                        children: [
                                          const Icon(Icons.location_on, size: 20, color: Colors.grey),
                                          Text(h.city, style: const TextStyle(color: Colors.grey)),
                                        ],
                                      ),

                                      const SizedBox(height: 6),

                                      Row(
                                        children: [
                                          Icon(Icons.star, color: Colors.amber.shade700),
                                          Text(" ${h.rating}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 18,
                                              color: marron,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 6),

                                      Text(
                                        "${h.price} DH / nuit",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ❤️ Icône Favori (Material + IconButton for proper hit-testing & feedback)
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Material(
                              color: Colors.transparent,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.9),
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  splashRadius: 20,
                                  onPressed: () async {
                                    await favoriteProvider.toggleFavorite({
                                      "id": h.id,
                                      "name": h.name,
                                      "city": h.city,
                                      "imageUrl": h.imageUrl,
                                      "rating": h.rating,
                                      "price": h.price,
                                    });
                                  },
                                  icon: Icon(
                                    isFav ? Icons.favorite : Icons.favorite_border,
                                    color: isFav ? Colors.red : Colors.grey,
                                    size: 22,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  // FILTRE BOTTOM SHEET
  void _openFilters(BuildContext context) {
    final provider = Provider.of<HotelProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),

      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Consumer<HotelProvider>(
            builder: (context, provider, _) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Filtres",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  // Ville
                  DropdownButton<String>(
                    value: provider.selectedCity,
                    isExpanded: true,
                    items: [
                      "Toutes",
                      ...provider.hotels.map((h) => h.city).toSet().toList(),
                    ].map((city) => DropdownMenuItem(value: city, child: Text(city))).toList(),
                    onChanged: (value) => provider.updateCity(value!),
                  ),

                  const SizedBox(height: 20),

                  Text("Min. Rating (${provider.minRating})"),
                  Slider(
                    min: 0,
                    max: 5,
                    divisions: 5,
                    value: provider.minRating,
                    onChanged: (v) => provider.updateRating(v),
                  ),

                  const SizedBox(height: 20),

                  Text("Prix maximum (${provider.maxPrice} DH)"),
                  Slider(
                    min: 100,
                    max: 5000,
                    divisions: 20,
                    value: provider.maxPrice,
                    onChanged: (v) => provider.updateMaxPrice(v),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
