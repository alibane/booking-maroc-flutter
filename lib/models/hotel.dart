class Hotel {
  final String id;
  final String name;
  final String city;
  final String imageUrl;
  final double price;
  final double rating;
  final String description;
  final bool isFavorite;

  Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.description,
    this.isFavorite = false,
  });

  // --- NOUVELLE MÉTHODE copyWith ---
  Hotel copyWith({
    String? id,
    String? name,
    String? city,
    String? imageUrl,
    double? price,
    double? rating,
    String? description,
    bool? isFavorite,
  }) {
    return Hotel(
      id: id ?? this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite, // C'est le champ clé pour toi !
    );
  }

  // --- FACTORY CONSTRUCTOR (pour la désérialisation JSON) ---
  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: json["id"].toString(),
      name: json["name"] ?? json["title"] ?? "",
      city: json["city"] ?? json["category"] ?? "",
      imageUrl: json["imageUrl"] ??
          ((json["images"] != null && json["images"] is List && json["images"].isNotEmpty)
              ? json["images"][0]
              : ""),
      price: double.tryParse(json["price"].toString()) ?? 0.0,
      rating: double.tryParse(json["rating"].toString()) ?? 0.0,
      description: json["description"] ?? "Aucune description disponible",
      isFavorite: json["isFavorite"] ?? false,
    );
  }

  // Convert this model to JSON-like map (useful for returning local sample data)
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "city": city,
      "imageUrl": imageUrl,
      "price": price,
      "rating": rating,
      "description": description,
      "isFavorite": isFavorite,
    };
  }
}