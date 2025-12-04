class Booking {
  final int? id;
  final int userId;
  final int propertyId;
  final DateTime bookingDate;
  final String bookingTime;
  final int guests;
  final String purpose;
  final String? notes;
  final String status;
  final String? cancellationReason;
  final DateTime? cancellationDate;
  final String? paymentId;
  final double? amount;
  final String? paymentStatus;
  final String? paymentMethod;
  final DateTime createdAt;
  final DateTime updatedAt;

  Booking({
    this.id,
    required this.userId,
    required this.propertyId,
    required this.bookingDate,
    required this.bookingTime,
    required this.guests,
    required this.purpose,
    this.notes,
    this.status = 'pending',
    this.cancellationReason,
    this.cancellationDate,
    this.paymentId,
    this.amount,
    this.paymentStatus,
    this.paymentMethod,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'propertyId': propertyId,
      'bookingDate': bookingDate.toIso8601String(),
      'bookingTime': bookingTime,
      'guests': guests,
      'purpose': purpose,
      'notes': notes,
      'status': status,
      'cancellationReason': cancellationReason,
      'cancellationDate': cancellationDate?.toIso8601String(),
      'paymentId': paymentId,
      'amount': amount,
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'],
      userId: map['userId'],
      propertyId: map['propertyId'],
      bookingDate: DateTime.parse(map['bookingDate']),
      bookingTime: map['bookingTime'],
      guests: map['guests'],
      purpose: map['purpose'],
      notes: map['notes'],
      status: map['status'] ?? 'pending',
      cancellationReason: map['cancellationReason'],
      cancellationDate: map['cancellationDate'] != null
          ? DateTime.parse(map['cancellationDate'])
          : null,
      paymentId: map['paymentId'],
      amount: map['amount'],
      paymentStatus: map['paymentStatus'],
      paymentMethod: map['paymentMethod'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Booking copyWith({
    int? id,
    int? userId,
    int? propertyId,
    DateTime? bookingDate,
    String? bookingTime,
    int? guests,
    String? purpose,
    String? notes,
    String? status,
    String? cancellationReason,
    DateTime? cancellationDate,
    String? paymentId,
    double? amount,
    String? paymentStatus,
    String? paymentMethod,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Booking(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      propertyId: propertyId ?? this.propertyId,
      bookingDate: bookingDate ?? this.bookingDate,
      bookingTime: bookingTime ?? this.bookingTime,
      guests: guests ?? this.guests,
      purpose: purpose ?? this.purpose,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      cancellationDate: cancellationDate ?? this.cancellationDate,
      paymentId: paymentId ?? this.paymentId,
      amount: amount ?? this.amount,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
