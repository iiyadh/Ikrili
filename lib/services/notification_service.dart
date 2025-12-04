import '../database/database_helper.dart';
import '../models/notification_model.dart';

class NotificationService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Create a notification
  Future<Map<String, dynamic>> createNotification({
    required int userId,
    required String title,
    required String message,
    required String type,
    int? referenceId,
    String? referenceType,
    String? actionUrl,
    Map<String, dynamic>? data,
  }) async {
    try {
      final now = DateTime.now();
      final notification = NotificationModel(
        userId: userId,
        title: title,
        message: message,
        type: type,
        referenceId: referenceId,
        referenceType: referenceType,
        actionUrl: actionUrl,
        data: data,
        createdAt: now,
        updatedAt: now,
      );

      final id = await _db.createNotification(notification);
      
      return {
        'success': true,
        'message': 'Notification created successfully',
        'notificationId': id
      };
    } catch (e) {
      return {'success': false, 'message': 'Failed to create notification: $e'};
    }
  }

  // Get all notifications for a user
  Future<List<NotificationModel>> getUserNotifications(int userId) async {
    try {
      return await _db.getNotificationsByUser(userId);
    } catch (e) {
      return [];
    }
  }

  // Get unread notifications
  Future<List<NotificationModel>> getUnreadNotifications(int userId) async {
    try {
      return await _db.getUnreadNotifications(userId);
    } catch (e) {
      return [];
    }
  }

  // Get unread notification count
  Future<int> getUnreadCount(int userId) async {
    try {
      return await _db.getUnreadNotificationCount(userId);
    } catch (e) {
      return 0;
    }
  }

  // Mark notification as read
  Future<Map<String, dynamic>> markAsRead(int notificationId) async {
    try {
      await _db.markNotificationAsRead(notificationId);
      
      return {'success': true, 'message': 'Notification marked as read'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to mark notification as read: $e'};
    }
  }

  // Mark all notifications as read
  Future<Map<String, dynamic>> markAllAsRead(int userId) async {
    try {
      await _db.markAllNotificationsAsRead(userId);
      
      return {'success': true, 'message': 'All notifications marked as read'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to mark notifications as read: $e'};
    }
  }

  // Delete notification
  Future<Map<String, dynamic>> deleteNotification(int notificationId) async {
    try {
      await _db.deleteNotification(notificationId);
      
      return {'success': true, 'message': 'Notification deleted successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to delete notification: $e'};
    }
  }

  // Notification types helper
  static const String TYPE_BOOKING = 'booking';
  static const String TYPE_PAYMENT = 'payment';
  static const String TYPE_MESSAGE = 'message';
  static const String TYPE_PROPERTY = 'property';
  static const String TYPE_SYSTEM = 'system';

  // Send booking notification
  Future<void> sendBookingNotification(int userId, int bookingId, String status) async {
    String title = 'Booking Update';
    String message = '';

    switch (status) {
      case 'confirmed':
        message = 'Your booking has been confirmed!';
        break;
      case 'cancelled':
        message = 'Your booking has been cancelled.';
        break;
      case 'completed':
        message = 'Your booking has been completed.';
        break;
      default:
        message = 'Your booking status has been updated.';
    }

    await createNotification(
      userId: userId,
      title: title,
      message: message,
      type: TYPE_BOOKING,
      referenceId: bookingId,
      referenceType: 'booking',
      actionUrl: '/booking-details',
    );
  }

  // Send payment notification
  Future<void> sendPaymentNotification(int userId, int paymentId, String status) async {
    String title = 'Payment Update';
    String message = '';

    switch (status) {
      case 'completed':
        message = 'Your payment has been processed successfully!';
        break;
      case 'failed':
        message = 'Your payment has failed. Please try again.';
        break;
      case 'refunded':
        message = 'Your payment has been refunded.';
        break;
      default:
        message = 'Your payment status has been updated.';
    }

    await createNotification(
      userId: userId,
      title: title,
      message: message,
      type: TYPE_PAYMENT,
      referenceId: paymentId,
      referenceType: 'payment',
    );
  }

  // Send message notification
  Future<void> sendMessageNotification(int userId, String senderName) async {
    await createNotification(
      userId: userId,
      title: 'New Message',
      message: 'You have a new message from $senderName',
      type: TYPE_MESSAGE,
      actionUrl: '/chat-list',
    );
  }

  // Send property notification
  Future<void> sendPropertyNotification(int userId, int propertyId, String action) async {
    String message = '';

    switch (action) {
      case 'new':
        message = 'A new property matching your preferences is available!';
        break;
      case 'updated':
        message = 'A property you favorited has been updated.';
        break;
      case 'price_drop':
        message = 'Price drop alert on a property you favorited!';
        break;
      default:
        message = 'Property update notification.';
    }

    await createNotification(
      userId: userId,
      title: 'Property Update',
      message: message,
      type: TYPE_PROPERTY,
      referenceId: propertyId,
      referenceType: 'property',
      actionUrl: '/property-details',
    );
  }
}
