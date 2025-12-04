class User {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String? password;
  final String? profileImage;
  final DateTime joinedDate;
  final int propertiesListed;
  final int propertiesRented;
  final double rating;
  final bool emailVerified;
  final String? resetToken;
  final DateTime? resetTokenExpiry;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.password,
    this.profileImage,
    required this.joinedDate,
    this.propertiesListed = 0,
    this.propertiesRented = 0,
    this.rating = 0.0,
    this.emailVerified = false,
    this.resetToken,
    this.resetTokenExpiry,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'profileImage': profileImage,
      'joinedDate': joinedDate.toIso8601String(),
      'propertiesListed': propertiesListed,
      'propertiesRented': propertiesRented,
      'rating': rating,
      'emailVerified': emailVerified ? 1 : 0,
      'resetToken': resetToken,
      'resetTokenExpiry': resetTokenExpiry?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
      password: map['password'],
      profileImage: map['profileImage'],
      joinedDate: DateTime.parse(map['joinedDate']),
      propertiesListed: map['propertiesListed'] ?? 0,
      propertiesRented: map['propertiesRented'] ?? 0,
      rating: map['rating'] ?? 0.0,
      emailVerified: map['emailVerified'] == 1,
      resetToken: map['resetToken'],
      resetTokenExpiry: map['resetTokenExpiry'] != null
          ? DateTime.parse(map['resetTokenExpiry'])
          : null,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? profileImage,
    DateTime? joinedDate,
    int? propertiesListed,
    int? propertiesRented,
    double? rating,
    bool? emailVerified,
    String? resetToken,
    DateTime? resetTokenExpiry,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      profileImage: profileImage ?? this.profileImage,
      joinedDate: joinedDate ?? this.joinedDate,
      propertiesListed: propertiesListed ?? this.propertiesListed,
      propertiesRented: propertiesRented ?? this.propertiesRented,
      rating: rating ?? this.rating,
      emailVerified: emailVerified ?? this.emailVerified,
      resetToken: resetToken ?? this.resetToken,
      resetTokenExpiry: resetTokenExpiry ?? this.resetTokenExpiry,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
