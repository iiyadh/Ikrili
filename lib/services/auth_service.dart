import '../database/database_helper.dart';
import '../models/user_model.dart';
import '../models/settings_model.dart';

class AuthService {
  final DatabaseHelper _db = DatabaseHelper.instance;
  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  // Register a new user
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      // Check if email already exists
      final existingUser = await _db.getUserByEmail(email);
      if (existingUser != null) {
        return {'success': false, 'message': 'Email already registered'};
      }

      // Create new user
      final now = DateTime.now();
      final user = User(
        name: name,
        email: email,
        phone: phone,
        password: password, // In production, hash this password!
        joinedDate: now,
        emailVerified: false,
        createdAt: now,
        updatedAt: now,
      );

      final userId = await _db.createUser(user);

      // Create default settings for the user
      final settings = Settings(
        userId: userId,
        createdAt: now,
        updatedAt: now,
      );
      await _db.createSettings(settings);

      _currentUser = user.copyWith(id: userId);

      return {
        'success': true,
        'message': 'Registration successful',
        'user': _currentUser
      };
    } catch (e) {
      return {'success': false, 'message': 'Registration failed: $e'};
    }
  }

  // Login user
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _db.getUserByEmail(email);

      if (user == null) {
        return {'success': false, 'message': 'User not found'};
      }

      // In production, compare hashed passwords
      if (user.password != password) {
        return {'success': false, 'message': 'Invalid password'};
      }

      _currentUser = user;

      return {
        'success': true,
        'message': 'Login successful',
        'user': _currentUser
      };
    } catch (e) {
      return {'success': false, 'message': 'Login failed: $e'};
    }
  }

  // Logout user
  Future<void> logout() async {
    _currentUser = null;
  }

  // Verify email
  Future<Map<String, dynamic>> verifyEmail(String email) async {
    try {
      final user = await _db.getUserByEmail(email);
      if (user == null) {
        return {'success': false, 'message': 'User not found'};
      }

      final updatedUser = user.copyWith(
        emailVerified: true,
        updatedAt: DateTime.now(),
      );
      await _db.updateUser(updatedUser);

      if (_currentUser?.email == email) {
        _currentUser = updatedUser;
      }

      return {'success': true, 'message': 'Email verified successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Email verification failed: $e'};
    }
  }

  // Request password reset
  Future<Map<String, dynamic>> requestPasswordReset(String email) async {
    try {
      final user = await _db.getUserByEmail(email);
      if (user == null) {
        return {'success': false, 'message': 'User not found'};
      }

      // Generate reset token (in production, use a secure random token)
      final resetToken = DateTime.now().millisecondsSinceEpoch.toString();
      final resetTokenExpiry = DateTime.now().add(Duration(hours: 1));

      final updatedUser = user.copyWith(
        resetToken: resetToken,
        resetTokenExpiry: resetTokenExpiry,
        updatedAt: DateTime.now(),
      );
      await _db.updateUser(updatedUser);

      return {
        'success': true,
        'message': 'Password reset email sent',
        'token': resetToken
      };
    } catch (e) {
      return {'success': false, 'message': 'Password reset failed: $e'};
    }
  }

  // Reset password
  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    try {
      final user = await _db.getUserByEmail(email);
      if (user == null) {
        return {'success': false, 'message': 'User not found'};
      }

      if (user.resetToken != token) {
        return {'success': false, 'message': 'Invalid reset token'};
      }

      if (user.resetTokenExpiry == null ||
          user.resetTokenExpiry!.isBefore(DateTime.now())) {
        return {'success': false, 'message': 'Reset token expired'};
      }

      // Update password (in production, hash this password!)
      final updatedUser = user.copyWith(
        password: newPassword,
        resetToken: null,
        resetTokenExpiry: null,
        updatedAt: DateTime.now(),
      );
      await _db.updateUser(updatedUser);

      return {'success': true, 'message': 'Password reset successful'};
    } catch (e) {
      return {'success': false, 'message': 'Password reset failed: $e'};
    }
  }

  // Update user profile
  Future<Map<String, dynamic>> updateProfile(User user) async {
    try {
      final updatedUser = user.copyWith(updatedAt: DateTime.now());
      await _db.updateUser(updatedUser);

      if (_currentUser?.id == user.id) {
        _currentUser = updatedUser;
      }

      return {'success': true, 'message': 'Profile updated successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Profile update failed: $e'};
    }
  }

  // Get user by ID
  Future<User?> getUserById(int id) async {
    return await _db.getUserById(id);
  }
}
