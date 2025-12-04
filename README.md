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
<img width="972" height="641" alt="image" src="https://github.com/user-attachments/assets/7bf9cdd8-e540-413b-824a-4eb0618e13f6" />
<img width="698" height="822" alt="image" src="https://github.com/user-attachments/assets/5abf869b-e13c-4611-839b-63a5292cbf5e" />
<img width="694" height="645" alt="image" src="https://github.com/user-attachments/assets/0af342e7-4750-4547-b13c-9d93946914fe" />
<img width="712" height="920" alt="image" src="https://github.com/user-attachments/assets/1517b98a-7619-4918-84e9-5db809b4929a" />
<img width="708" height="927" alt="image" src="https://github.com/user-attachments/assets/7e7373d2-91ff-4a3d-b6c5-cbe171aff911" />
<img width="379" height="921" alt="image" src="https://github.com/user-attachments/assets/5d94b4a5-db6d-47c2-8c13-89b6fa1e9517" />
<img width="694" height="929" alt="image" src="https://github.com/user-attachments/assets/88f14977-6953-4e60-938b-6ffb295c9f61" />
<img width="680" height="894" alt="image" src="https://github.com/user-attachments/assets/f6ba6187-cfcb-4a02-af57-772a8138fab9" />
<img width="690" height="867" alt="image" src="https://github.com/user-attachments/assets/e3c14cc4-c8e7-43d4-97cf-72616ca0255e" />
<img width="687" height="809" alt="image" src="https://github.com/user-attachments/assets/9a642218-3baa-4cb3-ae66-eb0d2ea05795" />
<img width="677" height="919" alt="image" src="https://github.com/user-attachments/assets/149d4220-bf55-488b-9bbc-2cd10013ef85" />
<img width="565" height="448" alt="image" src="https://github.com/user-attachments/assets/8bc64e2a-b5ed-4594-82e9-9d21074ef76d" />
<img width="698" height="919" alt="image" src="https://github.com/user-attachments/assets/ecd87118-8bec-46cd-b59b-ce044343ef3b" />
<img width="698" height="919" alt="image" src="https://github.com/user-attachments/assets/15c4d806-cfd4-4ad2-a955-024a6def2483" />
<img width="714" height="547" alt="image" src="https://github.com/user-attachments/assets/f6e286af-4c45-4f96-8ac5-11902029ec4e" />
<img width="699" height="939" alt="image" src="https://github.com/user-attachments/assets/bedca0e2-e9ee-42c3-a0b4-9b873038c1f4" />
<img width="709" height="933" alt="image" src="https://github.com/user-attachments/assets/117fa1d5-adcc-49b3-b681-a656c8e6469f" />
<img width="681" height="354" alt="image" src="https://github.com/user-attachments/assets/543085e0-057a-4747-8178-7d51afcf747e" />
<img width="681" height="354" alt="image" src="https://github.com/user-attachments/assets/32789cbb-bb1e-429e-b311-f0e719a88b6f" />
<img width="709" height="930" alt="image" src="https://github.com/user-attachments/assets/9a932c7e-660d-4f9d-b5ef-110f99114a7b" />
<img width="692" height="536" alt="image" src="https://github.com/user-attachments/assets/284a6de2-7776-4798-a7fc-131e1671523c" />
<img width="699" height="934" alt="image" src="https://github.com/user-attachments/assets/6c47a7bd-df8b-4b78-a9b4-159a1210e485" />
<img width="711" height="896" alt="image" src="https://github.com/user-attachments/assets/7ee37196-0322-41e8-aeb4-d02c62f3d47d" />
<img width="697" height="937" alt="image" src="https://github.com/user-attachments/assets/9f6f0469-6894-4802-9f1f-47bbb0eb2c13" />
<img width="702" height="937" alt="image" src="https://github.com/user-attachments/assets/a127e76f-976e-4ef2-b4f5-068ba64dddf5" />
<img width="710" height="944" alt="image" src="https://github.com/user-attachments/assets/e51881dc-1fb9-451e-ad02-8d106162ea5c" />
<img width="706" height="937" alt="image" src="https://github.com/user-attachments/assets/ffc11935-4a64-4b18-8d7e-8c28556a7973" />
<img width="707" height="941" alt="image" src="https://github.com/user-attachments/assets/002283e1-69ff-424e-90be-747c6fbc69d3" />
<img width="698" height="923" alt="image" src="https://github.com/user-attachments/assets/352063be-a7c5-4373-8b32-564601af0f0c" />
<img width="698" height="923" alt="image" src="https://github.com/user-attachments/assets/bad9a6c0-85d9-4c1b-84b1-2b5c55a94569" />
<img width="708" height="933" alt="image" src="https://github.com/user-attachments/assets/35e07b1d-51d1-4538-b798-a5c6c852480c" />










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
