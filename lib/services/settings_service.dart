import '../database/database_helper.dart';
import '../models/settings_model.dart';

class SettingsService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Get user settings
  Future<Settings?> getUserSettings(int userId) async {
    try {
      Settings? settings = await _db.getSettingsByUser(userId);
      
      // If settings don't exist, create default ones
      if (settings == null) {
        final now = DateTime.now();
        final defaultSettings = Settings(
          userId: userId,
          createdAt: now,
          updatedAt: now,
        );
        await _db.createSettings(defaultSettings);
        return defaultSettings;
      }
      
      return settings;
    } catch (e) {
      return null;
    }
  }

  // Update settings
  Future<Map<String, dynamic>> updateSettings(Settings settings) async {
    try {
      final updated = settings.copyWith(updatedAt: DateTime.now());
      await _db.updateSettings(updated);
      
      return {'success': true, 'message': 'Settings updated successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to update settings: $e'};
    }
  }

  // Update notification settings
  Future<Map<String, dynamic>> updateNotificationSettings({
    required int userId,
    bool? pushNotifications,
    bool? emailNotifications,
    bool? smsNotifications,
    bool? bookingAlerts,
    bool? chatMessages,
    bool? propertyUpdates,
    bool? marketingEmails,
  }) async {
    try {
      final settings = await getUserSettings(userId);
      if (settings == null) {
        return {'success': false, 'message': 'Settings not found'};
      }

      final updated = settings.copyWith(
        pushNotifications: pushNotifications,
        emailNotifications: emailNotifications,
        smsNotifications: smsNotifications,
        bookingAlerts: bookingAlerts,
        chatMessages: chatMessages,
        propertyUpdates: propertyUpdates,
        marketingEmails: marketingEmails,
        updatedAt: DateTime.now(),
      );
      
      await _db.updateSettings(updated);
      
      return {'success': true, 'message': 'Notification settings updated'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to update notification settings: $e'};
    }
  }

  // Update privacy settings
  Future<Map<String, dynamic>> updatePrivacySettings({
    required int userId,
    String? privacyLevel,
    bool? showProfile,
    bool? showPhoneNumber,
    bool? showEmail,
  }) async {
    try {
      final settings = await getUserSettings(userId);
      if (settings == null) {
        return {'success': false, 'message': 'Settings not found'};
      }

      final updated = settings.copyWith(
        privacyLevel: privacyLevel,
        showProfile: showProfile,
        showPhoneNumber: showPhoneNumber,
        showEmail: showEmail,
        updatedAt: DateTime.now(),
      );
      
      await _db.updateSettings(updated);
      
      return {'success': true, 'message': 'Privacy settings updated'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to update privacy settings: $e'};
    }
  }

  // Update app preferences
  Future<Map<String, dynamic>> updateAppPreferences({
    required int userId,
    String? language,
    String? currency,
    String? theme,
    bool? locationServices,
  }) async {
    try {
      final settings = await getUserSettings(userId);
      if (settings == null) {
        return {'success': false, 'message': 'Settings not found'};
      }

      final updated = settings.copyWith(
        language: language,
        currency: currency,
        theme: theme,
        locationServices: locationServices,
        updatedAt: DateTime.now(),
      );
      
      await _db.updateSettings(updated);
      
      return {'success': true, 'message': 'App preferences updated'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to update app preferences: $e'};
    }
  }

  // Reset settings to default
  Future<Map<String, dynamic>> resetToDefault(int userId) async {
    try {
      final now = DateTime.now();
      final defaultSettings = Settings(
        userId: userId,
        createdAt: now,
        updatedAt: now,
      );
      
      await _db.updateSettings(defaultSettings);
      
      return {'success': true, 'message': 'Settings reset to default'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to reset settings: $e'};
    }
  }
}
