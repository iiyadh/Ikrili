import '../database/database_helper.dart';
import '../models/booking_model.dart';
import '../models/payment_model.dart';

class BookingService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Create a new booking
  Future<Map<String, dynamic>> createBooking(Booking booking) async {
    try {
      final now = DateTime.now();
      final bookingToCreate = booking.copyWith(
        createdAt: now,
        updatedAt: now,
        status: 'pending',
      );
      final id = await _db.createBooking(bookingToCreate);
      
      return {
        'success': true,
        'message': 'Booking created successfully',
        'bookingId': id
      };
    } catch (e) {
      return {'success': false, 'message': 'Failed to create booking: $e'};
    }
  }

  // Get booking by ID
  Future<Booking?> getBookingById(int id) async {
    try {
      return await _db.getBookingById(id);
    } catch (e) {
      return null;
    }
  }

  // Get bookings by user
  Future<List<Booking>> getBookingsByUser(int userId) async {
    try {
      return await _db.getBookingsByUser(userId);
    } catch (e) {
      return [];
    }
  }

  // Get bookings by property
  Future<List<Booking>> getBookingsByProperty(int propertyId) async {
    try {
      return await _db.getBookingsByProperty(propertyId);
    } catch (e) {
      return [];
    }
  }

  // Get bookings by status
  Future<List<Booking>> getBookingsByStatus(int userId, String status) async {
    try {
      return await _db.getBookingsByStatus(userId, status);
    } catch (e) {
      return [];
    }
  }

  // Update booking
  Future<Map<String, dynamic>> updateBooking(Booking booking) async {
    try {
      final updatedBooking = booking.copyWith(updatedAt: DateTime.now());
      await _db.updateBooking(updatedBooking);
      
      return {'success': true, 'message': 'Booking updated successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to update booking: $e'};
    }
  }

  // Confirm booking
  Future<Map<String, dynamic>> confirmBooking(int bookingId) async {
    try {
      final booking = await _db.getBookingById(bookingId);
      if (booking == null) {
        return {'success': false, 'message': 'Booking not found'};
      }

      final confirmed = booking.copyWith(
        status: 'confirmed',
        updatedAt: DateTime.now(),
      );
      await _db.updateBooking(confirmed);
      
      return {'success': true, 'message': 'Booking confirmed successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to confirm booking: $e'};
    }
  }

  // Cancel booking
  Future<Map<String, dynamic>> cancelBooking(int bookingId, String reason) async {
    try {
      await _db.cancelBooking(bookingId, reason);
      
      return {'success': true, 'message': 'Booking cancelled successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to cancel booking: $e'};
    }
  }

  // Complete booking
  Future<Map<String, dynamic>> completeBooking(int bookingId) async {
    try {
      final booking = await _db.getBookingById(bookingId);
      if (booking == null) {
        return {'success': false, 'message': 'Booking not found'};
      }

      final completed = booking.copyWith(
        status: 'completed',
        updatedAt: DateTime.now(),
      );
      await _db.updateBooking(completed);
      
      return {'success': true, 'message': 'Booking completed successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to complete booking: $e'};
    }
  }

  // Delete booking
  Future<Map<String, dynamic>> deleteBooking(int id) async {
    try {
      await _db.deleteBooking(id);
      
      return {'success': true, 'message': 'Booking deleted successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to delete booking: $e'};
    }
  }

  // Process payment for booking
  Future<Map<String, dynamic>> processPayment({
    required int bookingId,
    required int userId,
    required double amount,
    required String paymentMethod,
    String? paymentGateway,
  }) async {
    try {
      final now = DateTime.now();
      final payment = Payment(
        bookingId: bookingId,
        userId: userId,
        amount: amount,
        paymentMethod: paymentMethod,
        paymentGateway: paymentGateway,
        status: 'pending',
        createdAt: now,
        updatedAt: now,
      );

      final paymentId = await _db.createPayment(payment);
      
      // Simulate payment processing (in production, integrate with payment gateway)
      await Future.delayed(Duration(seconds: 2));
      
      // Update payment status to completed
      await _db.updatePaymentStatus(paymentId, 'completed');
      
      // Update booking with payment info
      final booking = await _db.getBookingById(bookingId);
      if (booking != null) {
        final updated = booking.copyWith(
          paymentId: paymentId.toString(),
          amount: amount,
          paymentStatus: 'completed',
          paymentMethod: paymentMethod,
          status: 'confirmed',
          updatedAt: now,
        );
        await _db.updateBooking(updated);
      }
      
      return {
        'success': true,
        'message': 'Payment processed successfully',
        'paymentId': paymentId
      };
    } catch (e) {
      return {'success': false, 'message': 'Payment processing failed: $e'};
    }
  }

  // Get payment by booking
  Future<Payment?> getPaymentByBooking(int bookingId) async {
    try {
      return await _db.getPaymentByBooking(bookingId);
    } catch (e) {
      return null;
    }
  }

  // Get user's payment history
  Future<List<Payment>> getPaymentHistory(int userId) async {
    try {
      return await _db.getPaymentsByUser(userId);
    } catch (e) {
      return [];
    }
  }
}
