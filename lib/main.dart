import 'package:flutter/material.dart';
import 'widgets/app_drawer.dart';
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/reset_password_screen.dart';
import 'screens/auth/verify_email_screen.dart';
import 'screens/auth/terms_conditions_screen.dart';
import 'screens/property/property_list_screen.dart';
import 'screens/property/property_details_screen.dart';
import 'screens/property/add_property_screen.dart';
import 'screens/property/edit_property_screen.dart';
import 'screens/property/property_map_screen.dart';
import 'screens/property/search_filter_screen.dart';
import 'screens/property/saved_properties_screen.dart';
import 'screens/booking/booking_screen.dart';
import 'screens/booking/booking_confirmation_screen.dart';
import 'screens/booking/booking_details_screen.dart';
import 'screens/booking/booking_history_screen.dart';
import 'screens/booking/payment_screen.dart';
import 'screens/chat/chat_list_screen.dart';
import 'screens/chat/chat_conversation_screen.dart';
import 'screens/chat/chat_contacts_screen.dart';
import 'screens/chat/chat_media_screen.dart';
import 'screens/profile/user_profile_screen.dart';
import 'screens/profile/edit_profile_screen.dart';
import 'screens/profile/my_properties_screen.dart';
import 'screens/profile/notifications_screen.dart';
import 'screens/profile/help_support_screen.dart';
import 'screens/profile/about_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Property App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: WelcomeScreen(),
      onGenerateRoute: (settings) {
        final args = settings.arguments as Map<String, dynamic>?;

        switch (settings.name) {
          // Core screens
          case '/welcome':
            return MaterialPageRoute(builder: (_) => WelcomeScreen());
          case '/home':
            return MaterialPageRoute(builder: (_) => HomeScreen());
          case '/favorites':
            return MaterialPageRoute(builder: (_) => FavoritesScreen());
          case '/settings':
            return MaterialPageRoute(builder: (_) => SettingsScreen());

          // Auth screens
          case '/login':
            return MaterialPageRoute(builder: (_) => LoginScreen());
          case '/register':
            return MaterialPageRoute(builder: (_) => RegisterScreen());
          case '/forgot-password':
            return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
          case '/reset-password':
            return MaterialPageRoute(
              builder: (_) => ResetPasswordScreen(
                email: args?['email'] ?? '',
              ),
            );
          case '/verify-email':
            return MaterialPageRoute(
              builder: (_) => VerifyEmailScreen(
                email: args?['email'] ?? '',
              ),
            );
          case '/terms-conditions':
            return MaterialPageRoute(builder: (_) => TermsConditionsScreen());

          // Property screens
          case '/property-list':
            return MaterialPageRoute(builder: (_) => PropertyListScreen());
          case '/property-details':
            return MaterialPageRoute(
              builder: (_) => PropertyDetailsScreen(
                property: args?['property'] ?? {},
              ),
            );
          case '/add-property':
            return MaterialPageRoute(builder: (_) => AddPropertyScreen());
          case '/edit-property':
            return MaterialPageRoute(
              builder: (_) => EditPropertyScreen(
                property: args?['property'] ?? {},
              ),
            );
          case '/property-map':
            return MaterialPageRoute(builder: (_) => PropertyMapScreen());
          case '/search-filter':
            return MaterialPageRoute(
              builder: (_) => SearchFilterScreen(
                currentFilters: args?['currentFilters'],
              ),
            );
          case '/saved-properties':
            return MaterialPageRoute(builder: (_) => SavedPropertiesScreen());

          // Booking screens
          case '/booking':
            return MaterialPageRoute(
              builder: (_) => BookingScreen(
                property: args?['property'] ?? {},
              ),
            );
          case '/booking-confirmation':
            return MaterialPageRoute(
              builder: (_) => BookingConfirmationScreen(
                bookingData: args?['bookingData'] ?? {},
                property: args?['property'] ?? {},
              ),
            );
          case '/booking-details':
            return MaterialPageRoute(
              builder: (_) => BookingDetailsScreen(
                bookingId: args?['bookingId'] ?? '',
                bookingData: args?['bookingData'] ?? {},
                property: args?['property'] ?? {},
              ),
            );
          case '/booking-history':
            return MaterialPageRoute(builder: (_) => BookingHistoryScreen());
          case '/payment':
            return MaterialPageRoute(
              builder: (_) => PaymentScreen(
                amount: args?['amount'] ?? 0.0,
                bookingId: args?['bookingId'] ?? '',
              ),
            );

          // Chat screens
          case '/chat-list':
            return MaterialPageRoute(builder: (_) => ChatListScreen());
          case '/chat-conversation':
            return MaterialPageRoute(
              builder: (_) => ChatConversationScreen(
                userName: args?['userName'] ?? 'User',
              ),
            );
          case '/chat-contacts':
            return MaterialPageRoute(builder: (_) => ChatContactsScreen());
          case '/chat-media':
            return MaterialPageRoute(
              builder: (_) => ChatMediaScreen(
                chatId: args?['chatId'] ?? '',
                userName: args?['userName'] ?? 'User',
              ),
            );

          // Profile screens
          case '/profile':
            return MaterialPageRoute(builder: (_) => UserProfileScreen());
          case '/edit-profile':
            return MaterialPageRoute(
              builder: (_) => EditProfileScreen(
                userData: args?['userData'] ?? {},
              ),
            );
          case '/my-properties':
            return MaterialPageRoute(builder: (_) => MyPropertiesScreen());
          case '/notifications':
            return MaterialPageRoute(builder: (_) => NotificationsScreen());
          case '/help-support':
            return MaterialPageRoute(builder: (_) => HelpSupportScreen());
          case '/about':
            return MaterialPageRoute(builder: (_) => AboutScreen());

          default:
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text('Page Not Found')),
                body: Center(
                  child: Text('404 - Page not found'),
                ),
              ),
            );
        }
      },
    );
  }
}
