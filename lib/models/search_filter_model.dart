class SearchFilter {
  final int? id;
  final int userId;
  final String filterName;
  final String? location;
  final String? propertyType;
  final double? minPrice;
  final double? maxPrice;
  final int? minBedrooms;
  final int? maxBedrooms;
  final int? minBathrooms;
  final int? maxBathrooms;
  final double? minArea;
  final double? maxArea;
  final List<String> amenities;
  final bool isSaved;
  final DateTime createdAt;
  final DateTime updatedAt;

  SearchFilter({
    this.id,
    required this.userId,
    required this.filterName,
    this.location,
    this.propertyType,
    this.minPrice,
    this.maxPrice,
    this.minBedrooms,
    this.maxBedrooms,
    this.minBathrooms,
    this.maxBathrooms,
    this.minArea,
    this.maxArea,
    this.amenities = const [],
    this.isSaved = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'filterName': filterName,
      'location': location,
      'propertyType': propertyType,
      'minPrice': minPrice,
      'maxPrice': maxPrice,
      'minBedrooms': minBedrooms,
      'maxBedrooms': maxBedrooms,
      'minBathrooms': minBathrooms,
      'maxBathrooms': maxBathrooms,
      'minArea': minArea,
      'maxArea': maxArea,
      'amenities': amenities.join(','),
      'isSaved': isSaved ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory SearchFilter.fromMap(Map<String, dynamic> map) {
    return SearchFilter(
      id: map['id'],
      userId: map['userId'],
      filterName: map['filterName'],
      location: map['location'],
      propertyType: map['propertyType'],
      minPrice: map['minPrice'],
      maxPrice: map['maxPrice'],
      minBedrooms: map['minBedrooms'],
      maxBedrooms: map['maxBedrooms'],
      minBathrooms: map['minBathrooms'],
      maxBathrooms: map['maxBathrooms'],
      minArea: map['minArea'],
      maxArea: map['maxArea'],
      amenities: map['amenities'] != null && map['amenities'].isNotEmpty
          ? map['amenities'].split(',')
          : [],
      isSaved: map['isSaved'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  SearchFilter copyWith({
    int? id,
    int? userId,
    String? filterName,
    String? location,
    String? propertyType,
    double? minPrice,
    double? maxPrice,
    int? minBedrooms,
    int? maxBedrooms,
    int? minBathrooms,
    int? maxBathrooms,
    double? minArea,
    double? maxArea,
    List<String>? amenities,
    bool? isSaved,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SearchFilter(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      filterName: filterName ?? this.filterName,
      location: location ?? this.location,
      propertyType: propertyType ?? this.propertyType,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      minBedrooms: minBedrooms ?? this.minBedrooms,
      maxBedrooms: maxBedrooms ?? this.maxBedrooms,
      minBathrooms: minBathrooms ?? this.minBathrooms,
      maxBathrooms: maxBathrooms ?? this.maxBathrooms,
      minArea: minArea ?? this.minArea,
      maxArea: maxArea ?? this.maxArea,
      amenities: amenities ?? this.amenities,
      isSaved: isSaved ?? this.isSaved,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
