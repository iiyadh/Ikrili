class Favorite {
  final int? id;
  final int userId;
  final int propertyId;
  final DateTime createdAt;

  Favorite({
    this.id,
    required this.userId,
    required this.propertyId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'propertyId': propertyId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Favorite.fromMap(Map<String, dynamic> map) {
    return Favorite(
      id: map['id'],
      userId: map['userId'],
      propertyId: map['propertyId'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Favorite copyWith({
    int? id,
    int? userId,
    int? propertyId,
    DateTime? createdAt,
  }) {
    return Favorite(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      propertyId: propertyId ?? this.propertyId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
