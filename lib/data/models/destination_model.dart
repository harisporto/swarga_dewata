class DestinationModel {
  final String id;
  final String name;
  final String category;
  final String location;
  final String district;
  final String shortDescription;
  final String fullDescription;
  final String history;
  final String tips;
  final String openingHours;
  final String ticketPrice;
  final double latitude;
  final double longitude;
  final String imagePath;
  final List<String> galleryImages;
  final List<String> highlights;
  final double rating;
  final int reviewCount;
  final bool isFeatured;

  const DestinationModel({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.district,
    required this.shortDescription,
    required this.fullDescription,
    required this.history,
    required this.tips,
    required this.openingHours,
    required this.ticketPrice,
    required this.latitude,
    required this.longitude,
    required this.imagePath,
    required this.galleryImages,
    required this.highlights,
    required this.rating,
    required this.reviewCount,
    required this.isFeatured,
  });

  factory DestinationModel.fromJson(Map<String, dynamic> json) {
    return DestinationModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      location: json['location'],
      district: json['district'],
      shortDescription: json['short_description'],
      fullDescription: json['full_description'],
      history: json['history'],
      tips: json['tips'],
      openingHours: json['opening_hours'],
      ticketPrice: json['ticket_price'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      imagePath: json['image_path'],
      galleryImages: List<String>.from(json['gallery_images']),
      highlights: List<String>.from(json['highlights']),
      rating: json['rating'].toDouble(),
      reviewCount: json['review_count'],
      isFeatured: json['is_featured'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'location': location,
      'district': district,
      'short_description': shortDescription,
      'full_description': fullDescription,
      'history': history,
      'tips': tips,
      'opening_hours': openingHours,
      'ticket_price': ticketPrice,
      'latitude': latitude,
      'longitude': longitude,
      'image_path': imagePath,
      'gallery_images': galleryImages,
      'highlights': highlights,
      'rating': rating,
      'review_count': reviewCount,
      'is_featured': isFeatured,
    };
  }
}

class DestinationCategory {
  static const String all = 'Semua';
  static const String temple = 'Pura & Candi';
  static const String beach = 'Pantai';
  static const String nature = 'Alam';
  static const String culture = 'Budaya';
  static const String adventure = 'Petualangan';

  static List<String> get all_categories => [
        all,
        temple,
        beach,
        nature,
        culture,
        adventure,
      ];
}