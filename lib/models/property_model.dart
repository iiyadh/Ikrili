class Property {
  final int? id;
  final int ownerId;
  final String title;
  final String description;
  final String type;
  final String location;
  final double latitude;
  final double longitude;
  final double price;
  final int bedrooms;
  final int bathrooms;
  final double area;
  final int yearBuilt;
  final String status;
  final List<String> images;
  final List<String> amenities;
  final bool isFeatured;
  final bool isAvailable;
  final int viewCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  Property({
    this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.type,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.price,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.yearBuilt,
    this.status = 'available',
    this.images = const [],
    this.amenities = const [],
    this.isFeatured = false,
    this.isAvailable = true,
    this.viewCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ownerId': ownerId,
      'title': title,
      'description': description,
      'type': type,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'price': price,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'yearBuilt': yearBuilt,
      'status': status,
      'images': images.join(','),
      'amenities': amenities.join(','),
      'isFeatured': isFeatured ? 1 : 0,
      'isAvailable': isAvailable ? 1 : 0,
      'viewCount': viewCount,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Property.fromMap(Map<String, dynamic> map) {
    return Property(
      id: map['id'],
      ownerId: map['ownerId'],
      title: map['title'],
      description: map['description'],
      type: map['type'],
      location: map['location'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      price: map['price'],
      bedrooms: map['bedrooms'],
      bathrooms: map['bathrooms'],
      area: map['area'],
      yearBuilt: map['yearBuilt'],
      status: map['status'] ?? 'available',
      images: map['images'] != null && map['images'].isNotEmpty
          ? map['images'].split(',')
          : [],
      amenities: map['amenities'] != null && map['amenities'].isNotEmpty
          ? map['amenities'].split(',')
          : [],
      isFeatured: map['isFeatured'] == 1,
      isAvailable: map['isAvailable'] == 1,
      viewCount: map['viewCount'] ?? 0,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Property copyWith({
    int? id,
    int? ownerId,
    String? title,
    String? description,
    String? type,
    String? location,
    double? latitude,
    double? longitude,
    double? price,
    int? bedrooms,
    int? bathrooms,
    double? area,
    int? yearBuilt,
    String? status,
    List<String>? images,
    List<String>? amenities,
    bool? isFeatured,
    bool? isAvailable,
    int? viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Property(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      price: price ?? this.price,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      area: area ?? this.area,
      yearBuilt: yearBuilt ?? this.yearBuilt,
      status: status ?? this.status,
      images: images ?? this.images,
      amenities: amenities ?? this.amenities,
      isFeatured: isFeatured ?? this.isFeatured,
      isAvailable: isAvailable ?? this.isAvailable,
      viewCount: viewCount ?? this.viewCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
