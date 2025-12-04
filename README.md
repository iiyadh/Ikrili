# Property Management App

A comprehensive Flutter application for property rental and management, featuring property listings, booking management, real-time chat, and user profiles.

## 📱 Overview

This is a full-featured property management mobile application built with Flutter. It provides a complete platform for property owners to list their properties and for renters to search, book, and manage their rental experiences.

## ✨ Key Features

### 🔐 Authentication & User Management
- User registration with email verification
- Secure login system
- Password recovery and reset functionality
- Terms and conditions acceptance
- User profile management with photo upload

### 🏠 Property Management
- **Browse Properties**: View available properties with detailed information
- **Property Details**: Comprehensive property information including:
  - High-quality images gallery
  - Location with map integration
  - Price, bedrooms, bathrooms, area
  - Amenities and features
  - Year built and status
- **Add/Edit Properties**: Property owners can list and manage their properties
- **Favorites**: Save properties to favorites for quick access
- **Advanced Search & Filters**: Find properties by type, location, price range, and more
- **Property Map View**: Interactive map showing property locations

### 📅 Booking System
- **Book Properties**: Complete booking flow with date selection
- **Booking Confirmation**: Instant booking confirmation with unique booking ID
- **Booking History**: View all past and current bookings
- **Booking Details**: Detailed view of each booking with status tracking
- **Cancel Bookings**: Cancel bookings with reason tracking
- **Payment Processing**: Integrated payment system for bookings

### 💬 Chat & Communication
- **Real-time Messaging**: Chat with property owners
- **Chat List**: View all conversations
- **Contact Management**: Access chat contacts
- **Media Sharing**: Share images in conversations

### 🔔 Notifications
- Booking confirmations
- Chat messages
- Property updates
- System notifications

### ⚙️ Settings & Preferences
- Account settings
- Notification preferences
- Privacy settings
- App preferences

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point
├── database/
│   └── database_helper.dart  # SQLite database manager
├── models/
│   ├── property_model.dart   # Property data model
│   ├── booking_model.dart    # Booking data model
│   ├── user_model.dart       # User data model
│   ├── chat_model.dart       # Chat data model
│   ├── favorite_model.dart   # Favorite data model
│   ├── notification_model.dart
│   ├── payment_model.dart
│   ├── search_filter_model.dart
│   └── settings_model.dart
├── screens/
│   ├── welcome_screen.dart   # App onboarding
│   ├── home_screen.dart      # Main dashboard
│   ├── auth/                 # Authentication screens
│   │   ├── login_screen.dart
│   │   ├── register_screen.dart
│   │   ├── forgot_password_screen.dart
│   │   ├── reset_password_screen.dart
│   │   ├── verify_email_screen.dart
│   │   └── terms_conditions_screen.dart
│   ├── property/             # Property-related screens
│   │   ├── property_list_screen.dart
│   │   ├── property_details_screen.dart
│   │   ├── add_property_screen.dart
│   │   ├── edit_property_screen.dart
│   │   ├── property_map_screen.dart
│   │   ├── search_filter_screen.dart
│   │   └── saved_properties_screen.dart
│   ├── booking/              # Booking screens
│   │   ├── booking_screen.dart
│   │   ├── booking_confirmation_screen.dart
│   │   ├── booking_details_screen.dart
│   │   ├── booking_history_screen.dart
│   │   └── payment_screen.dart
│   ├── chat/                 # Chat screens
│   │   ├── chat_list_screen.dart
│   │   ├── chat_conversation_screen.dart
│   │   ├── chat_contacts_screen.dart
│   │   └── chat_media_screen.dart
│   └── profile/              # Profile screens
│       ├── user_profile_screen.dart
│       ├── edit_profile_screen.dart
│       ├── my_properties_screen.dart
│       ├── notifications_screen.dart
│       ├── help_support_screen.dart
│       └── about_screen.dart
├── services/
│   ├── auth_service.dart     # Authentication logic
│   ├── property_service.dart # Property CRUD operations
│   ├── booking_service.dart  # Booking management
│   ├── chat_service.dart     # Chat functionality
│   ├── notification_service.dart
│   └── settings_service.dart
└── widgets/
    └── app_drawer.dart       # Navigation drawer
```

## 🛠️ Technologies & Dependencies

### Core Dependencies
- **flutter**: SDK for building the app
- **sqflite** (^2.3.3+2): Local SQLite database
- **path** (^1.9.0): Path manipulation
- **url_launcher** (^6.3.1): Launch URLs and make calls
- **image_picker** (^1.1.2): Pick images from gallery/camera
- **intl** (^0.19.0): Internationalization and date formatting

### Dev Dependencies
- **flutter_test**: Testing framework
- **flutter_lints** (^5.0.0): Linting rules

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For development
   flutter run

   # For specific device
   flutter run -d <device-id>
   ```

4. **Build the app**
   ```bash
   # Android
   flutter build apk

   # iOS
   flutter build ios

   # Web
   flutter build web
   ```

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🗄️ Database Schema

The app uses SQLite for local data persistence with the following main tables:

- **users**: User account information
- **properties**: Property listings
- **bookings**: Booking records
- **favorites**: Saved properties
- **chats**: Chat conversations
- **messages**: Chat messages
- **notifications**: User notifications
- **payments**: Payment records

## 📖 Navigation Flow

### Authentication Flow
1. **Welcome Screen** → Onboarding slides
2. **Login Screen** → Main entry point
3. **Register Screen** → New user registration
4. **Verify Email Screen** → Email verification
5. → **Home Screen** after successful login

### Main App Flow
- **Home Screen** with bottom navigation:
  - Property List
  - Favorites
  - Chat List
  - User Profile

### Property Flow
- Browse properties → View details → Book property → Confirmation

### Booking Flow
- Booking screen → Enter details → Payment → Confirmation → View history

For detailed navigation, see [NAVIGATION_GUIDE.md](NAVIGATION_GUIDE.md)

## 🔧 Configuration

### Database Configuration
The database is automatically initialized on first launch. See `lib/database/database_helper.dart` for schema details.

### Environment Setup
- No additional environment configuration required
- All data is stored locally in SQLite

## 📚 Additional Documentation

- [BOOKING_SERVICE_INTEGRATION.md](BOOKING_SERVICE_INTEGRATION.md) - Detailed booking service implementation
- [NAVIGATION_GUIDE.md](NAVIGATION_GUIDE.md) - Complete navigation flow
- [SCREEN_INTEGRATION_GUIDE.md](SCREEN_INTEGRATION_GUIDE.md) - Screen integration details
- [C4_MODEL.md](C4_MODEL.md) - Architecture
## 🎨 UI/UX Features

- Material Design components
- Responsive layouts for all screen sizes
- Bottom navigation for main sections
- Pull-to-refresh functionality
- Loading states and error handling
- Form validation
- Image galleries
- Interactive maps
- Search and filtering
- Dark/light theme support (settings)

## 🧪 Testing

Run tests with:
```bash
flutter test
```

## 📝 Version

**Current Version**: 1.0.0+1

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is a private package and is not published to pub.dev.

## 👨‍💻 Development

### Code Style
- Follows Flutter/Dart style guidelines
- Uses `flutter_lints` package for code quality
- See `analysis_options.yaml` for linting rules

### Best Practices
- Separation of concerns (Models, Services, Screens)
- State management using StatefulWidget
- Error handling and user feedback
- Input validation
- Responsive design patterns

## 🐛 Known Issues

- None currently reported

## 📞 Support


## screenshots


For support, please refer to:
- Help & Support screen within the app
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)

## 🔮 Future Enhancements

- Push notifications integration
- Payment gateway integration (Stripe/PayPal)
- Social media authentication
- Property reviews and ratings
- Advanced analytics dashboard
- Multi-language support
- Cloud backup and sync
- AR/VR property tours
- Calendar integration

---

Built with ❤️ using Flutter
