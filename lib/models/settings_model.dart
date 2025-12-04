class Settings {
  final int? id;
  final int userId;
  final bool pushNotifications;
  final bool emailNotifications;
  final bool smsNotifications;
  final bool bookingAlerts;
  final bool chatMessages;
  final bool propertyUpdates;
  final bool marketingEmails;
  final String language;
  final String currency;
  final String theme;
  final bool locationServices;
  final String privacyLevel;
  final bool showProfile;
  final bool showPhoneNumber;
  final bool showEmail;
  final DateTime createdAt;
  final DateTime updatedAt;

  Settings({
    this.id,
    required this.userId,
    this.pushNotifications = true,
    this.emailNotifications = true,
    this.smsNotifications = false,
    this.bookingAlerts = true,
    this.chatMessages = true,
    this.propertyUpdates = true,
    this.marketingEmails = false,
    this.language = 'English',
    this.currency = 'USD',
    this.theme = 'system',
    this.locationServices = true,
    this.privacyLevel = 'public',
    this.showProfile = true,
    this.showPhoneNumber = false,
    this.showEmail = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'pushNotifications': pushNotifications ? 1 : 0,
      'emailNotifications': emailNotifications ? 1 : 0,
      'smsNotifications': smsNotifications ? 1 : 0,
      'bookingAlerts': bookingAlerts ? 1 : 0,
      'chatMessages': chatMessages ? 1 : 0,
      'propertyUpdates': propertyUpdates ? 1 : 0,
      'marketingEmails': marketingEmails ? 1 : 0,
      'language': language,
      'currency': currency,
      'theme': theme,
      'locationServices': locationServices ? 1 : 0,
      'privacyLevel': privacyLevel,
      'showProfile': showProfile ? 1 : 0,
      'showPhoneNumber': showPhoneNumber ? 1 : 0,
      'showEmail': showEmail ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Settings.fromMap(Map<String, dynamic> map) {
    return Settings(
      id: map['id'],
      userId: map['userId'],
      pushNotifications: map['pushNotifications'] == 1,
      emailNotifications: map['emailNotifications'] == 1,
      smsNotifications: map['smsNotifications'] == 1,
      bookingAlerts: map['bookingAlerts'] == 1,
      chatMessages: map['chatMessages'] == 1,
      propertyUpdates: map['propertyUpdates'] == 1,
      marketingEmails: map['marketingEmails'] == 1,
      language: map['language'] ?? 'English',
      currency: map['currency'] ?? 'USD',
      theme: map['theme'] ?? 'system',
      locationServices: map['locationServices'] == 1,
      privacyLevel: map['privacyLevel'] ?? 'public',
      showProfile: map['showProfile'] == 1,
      showPhoneNumber: map['showPhoneNumber'] == 1,
      showEmail: map['showEmail'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Settings copyWith({
    int? id,
    int? userId,
    bool? pushNotifications,
    bool? emailNotifications,
    bool? smsNotifications,
    bool? bookingAlerts,
    bool? chatMessages,
    bool? propertyUpdates,
    bool? marketingEmails,
    String? language,
    String? currency,
    String? theme,
    bool? locationServices,
    String? privacyLevel,
    bool? showProfile,
    bool? showPhoneNumber,
    bool? showEmail,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Settings(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      smsNotifications: smsNotifications ?? this.smsNotifications,
      bookingAlerts: bookingAlerts ?? this.bookingAlerts,
      chatMessages: chatMessages ?? this.chatMessages,
      propertyUpdates: propertyUpdates ?? this.propertyUpdates,
      marketingEmails: marketingEmails ?? this.marketingEmails,
      language: language ?? this.language,
      currency: currency ?? this.currency,
      theme: theme ?? this.theme,
      locationServices: locationServices ?? this.locationServices,
      privacyLevel: privacyLevel ?? this.privacyLevel,
      showProfile: showProfile ?? this.showProfile,
      showPhoneNumber: showPhoneNumber ?? this.showPhoneNumber,
      showEmail: showEmail ?? this.showEmail,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
