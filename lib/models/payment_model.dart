class Payment {
  final int? id;
  final int bookingId;
  final int userId;
  final double amount;
  final String currency;
  final String paymentMethod;
  final String status;
  final String? transactionId;
  final String? paymentGateway;
  final Map<String, dynamic>? paymentDetails;
  final String? failureReason;
  final DateTime? paidAt;
  final DateTime? refundedAt;
  final double? refundAmount;
  final String? refundReason;
  final DateTime createdAt;
  final DateTime updatedAt;

  Payment({
    this.id,
    required this.bookingId,
    required this.userId,
    required this.amount,
    this.currency = 'USD',
    required this.paymentMethod,
    this.status = 'pending',
    this.transactionId,
    this.paymentGateway,
    this.paymentDetails,
    this.failureReason,
    this.paidAt,
    this.refundedAt,
    this.refundAmount,
    this.refundReason,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookingId': bookingId,
      'userId': userId,
      'amount': amount,
      'currency': currency,
      'paymentMethod': paymentMethod,
      'status': status,
      'transactionId': transactionId,
      'paymentGateway': paymentGateway,
      'paymentDetails': paymentDetails?.toString(),
      'failureReason': failureReason,
      'paidAt': paidAt?.toIso8601String(),
      'refundedAt': refundedAt?.toIso8601String(),
      'refundAmount': refundAmount,
      'refundReason': refundReason,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      id: map['id'],
      bookingId: map['bookingId'],
      userId: map['userId'],
      amount: map['amount'],
      currency: map['currency'] ?? 'USD',
      paymentMethod: map['paymentMethod'],
      status: map['status'] ?? 'pending',
      transactionId: map['transactionId'],
      paymentGateway: map['paymentGateway'],
      paymentDetails: map['paymentDetails'] != null
          ? map['paymentDetails'] as Map<String, dynamic>
          : null,
      failureReason: map['failureReason'],
      paidAt: map['paidAt'] != null ? DateTime.parse(map['paidAt']) : null,
      refundedAt:
          map['refundedAt'] != null ? DateTime.parse(map['refundedAt']) : null,
      refundAmount: map['refundAmount'],
      refundReason: map['refundReason'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Payment copyWith({
    int? id,
    int? bookingId,
    int? userId,
    double? amount,
    String? currency,
    String? paymentMethod,
    String? status,
    String? transactionId,
    String? paymentGateway,
    Map<String, dynamic>? paymentDetails,
    String? failureReason,
    DateTime? paidAt,
    DateTime? refundedAt,
    double? refundAmount,
    String? refundReason,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Payment(
      id: id ?? this.id,
      bookingId: bookingId ?? this.bookingId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      transactionId: transactionId ?? this.transactionId,
      paymentGateway: paymentGateway ?? this.paymentGateway,
      paymentDetails: paymentDetails ?? this.paymentDetails,
      failureReason: failureReason ?? this.failureReason,
      paidAt: paidAt ?? this.paidAt,
      refundedAt: refundedAt ?? this.refundedAt,
      refundAmount: refundAmount ?? this.refundAmount,
      refundReason: refundReason ?? this.refundReason,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
