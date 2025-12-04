# C4 Model - Property Management Application

This document describes the architecture of the Property Management Application using the C4 (Context, Container, Component, and Code) model.

## Table of Contents
1. [Level 1: System Context Diagram](#level-1-system-context-diagram)
2. [Level 2: Container Diagram](#level-2-container-diagram)
3. [Level 3: Component Diagram](#level-3-component-diagram)
4. [Level 4: Code Diagram](#level-4-code-diagram)

---

## Level 1: System Context Diagram

The System Context diagram shows the big picture - how the Property Management Application fits into the world around it.

```
┌─────────────────────────────────────────────────────────────────────┐
│                         System Context                               │
│                                                                      │
│                                                                      │
│  ┌──────────────┐                                  ┌──────────────┐ │
│  │   Property   │                                  │   Property   │ │
│  │    Owner     │                                  │   Renter     │ │
│  │              │                                  │              │ │
│  │  • Lists     │                                  │  • Searches  │ │
│  │    properties│                                  │    properties│ │
│  │  • Manages   │                                  │  • Books     │ │
│  │    bookings  │                                  │    properties│ │
│  │  • Chats     │                                  │  • Chats     │ │
│  └──────┬───────┘                                  └──────┬───────┘ │
│         │                                                 │         │
│         │                                                 │         │
│         │         ┌──────────────────────────┐          │         │
│         └────────►│   Property Management    │◄─────────┘         │
│                   │      Application         │                    │
│                   │                          │                    │
│                   │  • Property Listings     │                    │
│                   │  • Booking Management    │                    │
│                   │  • User Authentication   │                    │
│                   │  • Real-time Messaging   │                    │
│                   │  • Payment Processing    │                    │
│                   │  • Notifications         │                    │
│                   └────────┬─────────────────┘                    │
│                            │                                       │
│                            │                                       │
│                            ▼                                       │
│                   ┌─────────────────┐                             │
│                   │  External APIs  │                             │
│                   │                 │                             │
│                   │  • Map Service  │                             │
│                   │  • Image Picker │                             │
│                   │  • URL Launcher │                             │
│                   └─────────────────┘                             │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
```

### Key Elements:
- **Property Owner**: Lists and manages properties, handles bookings, communicates with renters
- **Property Renter**: Searches for properties, makes bookings, communicates with owners
- **Property Management Application**: Central system managing all operations
- **External APIs**: Third-party services for maps, image handling, and external links

---

## Level 2: Container Diagram

The Container diagram shows the high-level technology choices and how responsibilities are distributed across containers.

```
┌────────────────────────────────────────────────────────────────────────┐
│                          Container Diagram                              │
│                                                                         │
│  ┌──────────┐                                           ┌──────────┐   │
│  │ Property │                                           │ Property │   │
│  │  Owner   │                                           │  Renter  │   │
│  └────┬─────┘                                           └────┬─────┘   │
│       │                                                      │         │
│       │   Uses [HTTP/HTTPS]                 Uses [HTTP/HTTPS]│         │
│       │                                                      │         │
│       └──────────────────────┐      ┌──────────────────────┘         │
│                              │      │                                 │
│                              ▼      ▼                                 │
│              ┌───────────────────────────────────────┐                │
│              │    Flutter Mobile Application         │                │
│              │         [Dart/Flutter]                │                │
│              │                                       │                │
│              │  • Cross-platform UI                 │                │
│              │  • Material Design                   │                │
│              │  • State Management                  │                │
│              │  • Navigation & Routing              │                │
│              └──────────────┬────────────────────────┘                │
│                             │                                         │
│                             │ Reads/Writes                            │
│                             │                                         │
│                             ▼                                         │
│              ┌───────────────────────────────────────┐                │
│              │      SQLite Local Database            │                │
│              │         [SQLite]                      │                │
│              │                                       │                │
│              │  • Users                              │                │
│              │  • Properties                         │                │
│              │  • Bookings                           │                │
│              │  • Chats & Messages                   │                │
│              │  • Favorites                          │                │
│              │  • Notifications                      │                │
│              │  • Payments                           │                │
│              │  • Settings                           │                │
│              └───────────────────────────────────────┘                │
│                                                                        │
│              ┌───────────────────────────────────────┐                │
│              │     External Service Integrations     │                │
│              │                                       │                │
│              │  • url_launcher (^6.3.1)             │                │
│              │  • image_picker (^1.1.2)             │                │
│              │  • intl (^0.19.0)                    │                │
│              └───────────────────────────────────────┘                │
│                                                                        │
└────────────────────────────────────────────────────────────────────────┘
```

### Container Details:

#### 1. Flutter Mobile Application
- **Technology**: Dart/Flutter SDK 3.9.2+
- **Description**: Cross-platform mobile application
- **Responsibilities**:
  - User interface rendering
  - User interaction handling
  - Business logic execution
  - Local data management
  - Navigation and routing

#### 2. SQLite Local Database
- **Technology**: SQLite (via sqflite ^2.3.3+2)
- **Description**: Embedded relational database
- **Responsibilities**:
  - Persistent data storage
  - CRUD operations
  - Query execution
  - Transaction management

#### 3. External Service Integrations
- **url_launcher**: Open URLs, make phone calls, send emails
- **image_picker**: Camera and gallery access
- **intl**: Date/time formatting and internationalization

---

## Level 3: Component Diagram

The Component diagram shows the internal structure of the Flutter application container.

```
┌────────────────────────────────────────────────────────────────────────────┐
│                   Flutter Application Components                            │
│                                                                             │
│  ┌────────────────────────────────────────────────────────────────────┐    │
│  │                        Presentation Layer                           │    │
│  │                                                                     │    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐            │    │
│  │  │ Authentication│  │   Property   │  │   Booking    │            │    │
│  │  │    Screens   │  │   Screens    │  │   Screens    │            │    │
│  │  │              │  │              │  │              │            │    │
│  │  │ • Login      │  │ • List       │  │ • Create     │            │    │
│  │  │ • Register   │  │ • Details    │  │ • Details    │            │    │
│  │  │ • Verify     │  │ • Add/Edit   │  │ • History    │            │    │
│  │  │ • Reset      │  │ • Search     │  │ • Payment    │            │    │
│  │  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘            │    │
│  │         │                  │                  │                    │    │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐            │    │
│  │  │     Chat     │  │   Profile    │  │    Common    │            │    │
│  │  │   Screens    │  │   Screens    │  │   Widgets    │            │    │
│  │  │              │  │              │  │              │            │    │
│  │  │ • Chat List  │  │ • User       │  │ • Drawer     │            │    │
│  │  │ • Conversation│ │ • Edit       │  │ • Cards      │            │    │
│  │  │ • Contacts   │  │ • Settings   │  │ • Forms      │            │    │
│  │  │ • Media      │  │ • Notifications│ │ • Dialogs   │            │    │
│  │  └──────┬───────┘  └──────┬───────┘  └──────────────┘            │    │
│  └─────────┼──────────────────┼──────────────────────────────────────┘    │
│            │                  │                                            │
│            └──────────┬───────┘                                            │
│                       │                                                    │
│  ┌────────────────────┼────────────────────────────────────────────┐      │
│  │                    │         Business Logic Layer               │      │
│  │                    ▼                                             │      │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │      │
│  │  │     Auth     │  │   Property   │  │   Booking    │          │      │
│  │  │   Service    │  │   Service    │  │   Service    │          │      │
│  │  │              │  │              │  │              │          │      │
│  │  │ • Login      │  │ • Create     │  │ • Create     │          │      │
│  │  │ • Register   │  │ • Read       │  │ • Read       │          │      │
│  │  │ • Verify     │  │ • Update     │  │ • Update     │          │      │
│  │  │ • Reset      │  │ • Delete     │  │ • Cancel     │          │      │
│  │  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘          │      │
│  │         │                  │                  │                  │      │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │      │
│  │  │     Chat     │  │ Notification │  │   Settings   │          │      │
│  │  │   Service    │  │   Service    │  │   Service    │          │      │
│  │  │              │  │              │  │              │          │      │
│  │  │ • Messages   │  │ • Create     │  │ • Get        │          │      │
│  │  │ • Contacts   │  │ • Read       │  │ • Update     │          │      │
│  │  │ • Media      │  │ • Update     │  │ • Reset      │          │      │
│  │  └──────┬───────┘  └──────┬───────┘  └──────────────┘          │      │
│  └─────────┼──────────────────┼──────────────────────────────────────┘    │
│            │                  │                                            │
│            └──────────┬───────┘                                            │
│                       │                                                    │
│  ┌────────────────────┼────────────────────────────────────────────┐      │
│  │                    │           Data Layer                       │      │
│  │                    ▼                                             │      │
│  │  ┌──────────────────────────────────────────────────────┐       │      │
│  │  │            Database Helper                            │       │      │
│  │  │                                                       │       │      │
│  │  │  • Database initialization                           │       │      │
│  │  │  • Schema management                                 │       │      │
│  │  │  • CRUD operations                                   │       │      │
│  │  │  • Transaction management                            │       │      │
│  │  │  • Query execution                                   │       │      │
│  │  └──────────────────┬───────────────────────────────────┘       │      │
│  │                     │                                            │      │
│  │                     ▼                                            │      │
│  │  ┌─────────────────────────────────────────────────────────┐    │      │
│  │  │                  Data Models                            │    │      │
│  │  │                                                         │    │      │
│  │  │  User • Property • Booking • Chat • Favorite           │    │      │
│  │  │  Notification • Payment • SearchFilter • Settings      │    │      │
│  │  │                                                         │    │      │
│  │  │  • Data structure definitions                          │    │      │
│  │  │  • JSON serialization/deserialization                  │    │      │
│  │  │  • Database mapping (toMap/fromMap)                    │    │      │
│  │  └─────────────────────────────────────────────────────────┘    │      │
│  └──────────────────────────────────────────────────────────────────┘      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Component Details:

#### Presentation Layer
**Authentication Screens**
- Login, Register, Verify Email, Forgot Password, Reset Password
- Terms & Conditions

**Property Screens**
- Property List, Details, Add, Edit
- Search & Filters, Map View, Saved Properties

**Booking Screens**
- Booking Form, Confirmation, Details, History, Payment

**Chat Screens**
- Chat List, Conversation, Contacts, Media Gallery

**Profile Screens**
- User Profile, Edit Profile, My Properties
- Notifications, Help & Support, About

**Common Widgets**
- Navigation Drawer, Cards, Forms, Dialogs

#### Business Logic Layer
**Services** (Business logic and data orchestration)
- **AuthService**: User authentication and authorization
- **PropertyService**: Property CRUD operations and queries
- **BookingService**: Booking management and payment processing
- **ChatService**: Messaging and conversation management
- **NotificationService**: Notification creation and management
- **SettingsService**: User preferences and app settings

#### Data Layer
**Database Helper**
- Singleton pattern for database access
- Schema creation and migration
- Generic CRUD operations
- Transaction support

**Data Models**
- User, Property, Booking, Chat, Favorite
- Notification, Payment, SearchFilter, Settings
- Type-safe data structures
- Serialization support

---

## Level 4: Code Diagram

Detailed code-level diagrams for key components.

### 4.1 Property Service Class Diagram

```
┌───────────────────────────────────────────────────────────┐
│                    PropertyService                         │
├───────────────────────────────────────────────────────────┤
│ - _db: DatabaseHelper                                     │
├───────────────────────────────────────────────────────────┤
│ + createProperty(property: Property)                      │
│   → Future<Map<String, dynamic>>                          │
│                                                            │
│ + getPropertyById(id: int)                                │
│   → Future<Property?>                                     │
│                                                            │
│ + getAllProperties()                                      │
│   → Future<List<Property>>                                │
│                                                            │
│ + getPropertiesByOwner(ownerId: int)                      │
│   → Future<List<Property>>                                │
│                                                            │
│ + updateProperty(property: Property)                      │
│   → Future<Map<String, dynamic>>                          │
│                                                            │
│ + deleteProperty(id: int)                                 │
│   → Future<Map<String, dynamic>>                          │
│                                                            │
│ + searchProperties(filters: SearchFilterModel)           │
│   → Future<List<Property>>                                │
│                                                            │
│ + getFavoriteProperties(userId: int)                      │
│   → Future<List<Property>>                                │
│                                                            │
│ + toggleFavorite(userId: int, propertyId: int)            │
│   → Future<Map<String, dynamic>>                          │
└───────────────────────────────────────────────────────────┘
```

### 4.2 Booking Service Class Diagram

```
┌───────────────────────────────────────────────────────────┐
│                    BookingService                          │
├───────────────────────────────────────────────────────────┤
│ - _db: DatabaseHelper                                     │
├───────────────────────────────────────────────────────────┤
│ + createBooking(booking: Booking)                         │
│   → Future<Map<String, dynamic>>                          │
│                                                            │
│ + getBookingById(id: int)                                 │
│   → Future<Booking?>                                      │
│                                                            │
│ + getUserBookings(userId: int)                            │
│   → Future<List<Booking>>                                 │
│                                                            │
│ + getPropertyBookings(propertyId: int)                    │
│   → Future<List<Booking>>                                 │
│                                                            │
│ + updateBookingStatus(id: int, status: String)            │
│   → Future<Map<String, dynamic>>                          │
│                                                            │
│ + cancelBooking(id: int, reason: String)                  │
│   → Future<Map<String, dynamic>>                          │
│                                                            │
│ + processPayment(booking: Booking, payment: Payment)      │
│   → Future<Map<String, dynamic>>                          │
└───────────────────────────────────────────────────────────┘
```

### 4.3 Database Helper Class Diagram

```
┌───────────────────────────────────────────────────────────┐
│                   DatabaseHelper                           │
├───────────────────────────────────────────────────────────┤
│ - static instance: DatabaseHelper                         │
│ - _database: Database?                                    │
├───────────────────────────────────────────────────────────┤
│ - _init()                                                  │
│                                                            │
│ + database: Future<Database>                              │
│                                                            │
│ - _initDB(filePath: String): Future<Database>             │
│                                                            │
│ - _createDB(db: Database, version: int): Future<void>     │
│                                                            │
│ # User Operations                                         │
│ + createUser(user: User): Future<int>                     │
│ + getUserById(id: int): Future<User?>                     │
│ + getUserByEmail(email: String): Future<User?>            │
│ + updateUser(user: User): Future<int>                     │
│ + deleteUser(id: int): Future<int>                        │
│                                                            │
│ # Property Operations                                     │
│ + createProperty(property: Property): Future<int>         │
│ + getPropertyById(id: int): Future<Property?>             │
│ + getAllProperties(): Future<List<Property>>              │
│ + updateProperty(property: Property): Future<int>         │
│ + deleteProperty(id: int): Future<int>                    │
│ + incrementPropertyViewCount(id: int): Future<void>       │
│                                                            │
│ # Booking Operations                                      │
│ + createBooking(booking: Booking): Future<int>            │
│ + getBookingById(id: int): Future<Booking?>               │
│ + getUserBookings(userId: int): Future<List<Booking>>     │
│ + updateBooking(booking: Booking): Future<int>            │
│ + cancelBooking(id: int, reason: String): Future<int>     │
│                                                            │
│ # Chat Operations                                         │
│ # Favorite Operations                                     │
│ # Notification Operations                                 │
│ # Payment Operations                                      │
│ # Settings Operations                                     │
└───────────────────────────────────────────────────────────┘
```

### 4.4 Data Model: Property

```
┌───────────────────────────────────────────────────────────┐
│                      Property                              │
├───────────────────────────────────────────────────────────┤
│ + id: int?                                                │
│ + ownerId: int                                            │
│ + title: String                                           │
│ + description: String                                     │
│ + type: String                                            │
│ + location: String                                        │
│ + latitude: double                                        │
│ + longitude: double                                       │
│ + price: double                                           │
│ + bedrooms: int                                           │
│ + bathrooms: int                                          │
│ + area: double                                            │
│ + yearBuilt: int                                          │
│ + status: String                                          │
│ + images: List<String>                                    │
│ + amenities: List<String>                                 │
│ + isFeatured: bool                                        │
│ + isAvailable: bool                                       │
│ + viewCount: int                                          │
│ + createdAt: DateTime                                     │
│ + updatedAt: DateTime                                     │
├───────────────────────────────────────────────────────────┤
│ + toMap(): Map<String, dynamic>                           │
│ + fromMap(map: Map<String, dynamic>): Property            │
│ + copyWith(...): Property                                 │
└───────────────────────────────────────────────────────────┘
```

### 4.5 Data Model: Booking

```
┌───────────────────────────────────────────────────────────┐
│                      Booking                               │
├───────────────────────────────────────────────────────────┤
│ + id: int?                                                │
│ + userId: int                                             │
│ + propertyId: int                                         │
│ + bookingDate: DateTime                                   │
│ + bookingTime: String                                     │
│ + guests: int                                             │
│ + purpose: String                                         │
│ + notes: String?                                          │
│ + status: String                                          │
│ + cancellationReason: String?                             │
│ + cancellationDate: DateTime?                             │
│ + paymentId: String?                                      │
│ + totalAmount: double                                     │
│ + createdAt: DateTime                                     │
│ + updatedAt: DateTime                                     │
├───────────────────────────────────────────────────────────┤
│ + toMap(): Map<String, dynamic>                           │
│ + fromMap(map: Map<String, dynamic>): Booking             │
│ + copyWith(...): Booking                                  │
│ + getFormattedBookingId(): String                         │
└───────────────────────────────────────────────────────────┘
```

---

## Architecture Patterns & Principles

### 1. Layered Architecture
The application follows a clean three-layer architecture:
- **Presentation Layer**: UI components (Screens & Widgets)
- **Business Logic Layer**: Services (Domain logic)
- **Data Layer**: Database Helper & Models (Data access)

### 2. Design Patterns Used

#### Singleton Pattern
- **DatabaseHelper**: Ensures single database instance
- **Service classes**: Single instance per service

#### Repository Pattern
- Services act as repositories, abstracting data access
- Centralized data operations

#### Model-View Pattern
- Screens (View) separate from business logic (Services)
- Models represent data structures

#### Factory Pattern
- Model constructors with `fromMap()` factory methods
- Object creation from database records

### 3. SOLID Principles

#### Single Responsibility
- Each service handles one domain area
- Screens focus only on UI
- Models only represent data

#### Open/Closed
- Services can be extended without modification
- New features added through new services

#### Dependency Inversion
- Services depend on abstractions (DatabaseHelper)
- High-level modules don't depend on low-level modules

### 4. Key Architectural Decisions

#### Local-First Architecture
- SQLite for offline-first experience
- No backend server required in current version
- Data persists locally on device

#### Flutter Framework
- Cross-platform development (iOS, Android, Web, Desktop)
- Single codebase for multiple platforms
- Material Design components

#### State Management
- StatefulWidget for component state
- Service layer for business state
- Database as source of truth

---

## Data Flow Diagrams

### User Registration Flow
```
┌─────────┐      ┌──────────────┐      ┌─────────────┐      ┌──────────┐
│ User    │      │ Register     │      │    Auth     │      │ Database │
│         │      │ Screen       │      │   Service   │      │  Helper  │
└────┬────┘      └──────┬───────┘      └──────┬──────┘      └────┬─────┘
     │                  │                      │                  │
     │ Enter Details    │                      │                  │
     ├─────────────────►│                      │                  │
     │                  │                      │                  │
     │                  │ Validate & Register  │                  │
     │                  ├─────────────────────►│                  │
     │                  │                      │                  │
     │                  │                      │ Create User      │
     │                  │                      ├─────────────────►│
     │                  │                      │                  │
     │                  │                      │ User ID          │
     │                  │                      │◄─────────────────┤
     │                  │                      │                  │
     │                  │ Success Response     │                  │
     │                  │◄─────────────────────┤                  │
     │                  │                      │                  │
     │ Navigate to      │                      │                  │
     │ Verify Email     │                      │                  │
     │◄─────────────────┤                      │                  │
     │                  │                      │                  │
```

### Property Booking Flow
```
┌─────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐
│ Renter  │   │ Booking  │   │ Booking  │   │ Payment  │   │ Database │
│         │   │ Screen   │   │ Service  │   │ Service  │   │          │
└────┬────┘   └────┬─────┘   └────┬─────┘   └────┬─────┘   └────┬─────┘
     │             │              │              │              │
     │ Fill Form   │              │              │              │
     ├────────────►│              │              │              │
     │             │              │              │              │
     │             │ Create       │              │              │
     │             │ Booking      │              │              │
     │             ├─────────────►│              │              │
     │             │              │              │              │
     │             │              │ Save Booking │              │
     │             │              ├─────────────────────────────►│
     │             │              │              │              │
     │             │              │ Booking ID   │              │
     │             │              │◄─────────────────────────────┤
     │             │              │              │              │
     │             │ Booking ID   │              │              │
     │             │◄─────────────┤              │              │
     │             │              │              │              │
     │ Show        │              │              │              │
     │ Confirmation│              │              │              │
     │◄────────────┤              │              │              │
     │             │              │              │              │
     │ Make Payment│              │              │              │
     ├────────────►│              │              │              │
     │             │              │              │              │
     │             │              │ Process      │              │
     │             │              │ Payment      │              │
     │             │              ├─────────────►│              │
     │             │              │              │              │
     │             │              │              │ Save Payment │
     │             │              │              ├─────────────►│
     │             │              │              │              │
     │             │              │              │ Update       │
     │             │              │              │ Booking      │
     │             │              │              ├─────────────►│
```

### Property Search Flow
```
┌─────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐
│  User   │   │ Search   │   │ Property │   │ Database │
│         │   │ Screen   │   │ Service  │   │          │
└────┬────┘   └────┬─────┘   └────┬─────┘   └────┬─────┘
     │             │              │              │
     │ Enter       │              │              │
     │ Filters     │              │              │
     ├────────────►│              │              │
     │             │              │              │
     │             │ Search       │              │
     │             │ Properties   │              │
     │             ├─────────────►│              │
     │             │              │              │
     │             │              │ Query DB     │
     │             │              ├─────────────►│
     │             │              │              │
     │             │              │ Results      │
     │             │              │◄─────────────┤
     │             │              │              │
     │             │ Property     │              │
     │             │ List         │              │
     │             │◄─────────────┤              │
     │             │              │              │
     │ Display     │              │              │
     │ Results     │              │              │
     │◄────────────┤              │              │
     │             │              │              │
     │ Select      │              │              │
     │ Property    │              │              │
     ├────────────►│              │              │
     │             │              │              │
     │             │ Get Details  │              │
     │             ├─────────────►│              │
     │             │              │              │
     │             │              │ Fetch +      │
     │             │              │ Increment    │
     │             │              │ View Count   │
     │             │              ├─────────────►│
```

---

## Database Schema

### Entity Relationship Diagram

```
┌─────────────────┐         ┌─────────────────┐         ┌─────────────────┐
│     users       │         │   properties    │         │    bookings     │
├─────────────────┤         ├─────────────────┤         ├─────────────────┤
│ id (PK)         │◄───────┐│ id (PK)         │◄───────┐│ id (PK)         │
│ name            │        ││ ownerId (FK)    │        ││ userId (FK)     │
│ email (UNIQUE)  │        │└─────────────────┘        ││ propertyId (FK) │
│ phone           │        │         │                  │└─────────────────┘
│ password        │        │         │                  │         │
│ profileImage    │        │         │                  │         │
│ joinedDate      │        │         └──────────────────┘         │
│ emailVerified   │        │                                      │
│ ...             │        │                                      │
└─────────────────┘        │                                      │
         │                 │                                      │
         │                 │         ┌─────────────────┐          │
         │                 └────────►│   favorites     │          │
         │                           ├─────────────────┤          │
         │                           │ id (PK)         │          │
         │                           │ userId (FK)     │          │
         │                           │ propertyId (FK) │          │
         │                           └─────────────────┘          │
         │                                                        │
         │                 ┌─────────────────┐                   │
         └────────────────►│      chats      │                   │
         │                 ├─────────────────┤                   │
         │                 │ id (PK)         │                   │
         │                 │ user1Id (FK)    │                   │
         │                 │ user2Id (FK)    │                   │
         │                 │ propertyId (FK) │                   │
         │                 └─────────────────┘                   │
         │                          │                            │
         │                          │                            │
         │                 ┌─────────────────┐                   │
         │                 │    messages     │                   │
         │                 ├─────────────────┤                   │
         │                 │ id (PK)         │                   │
         │                 │ chatId (FK)     │                   │
         │                 │ senderId (FK)   │                   │
         │                 │ message         │                   │
         │                 │ timestamp       │                   │
         │                 └─────────────────┘                   │
         │                                                        │
         │                 ┌─────────────────┐                   │
         └────────────────►│ notifications   │                   │
                           ├─────────────────┤                   │
                           │ id (PK)         │                   │
                           │ userId (FK)     │                   │
                           │ title           │                   │
                           │ message         │                   │
                           │ type            │                   │
                           │ isRead          │                   │
                           └─────────────────┘
```

---

## Security Considerations

### 1. Data Security
- Local SQLite database stored in app's private directory
- Password hashing (should be implemented with bcrypt/scrypt)
- User authentication required for sensitive operations

### 2. Input Validation
- Form validation in all screens
- SQL injection prevention through parameterized queries
- Email format validation
- Phone number validation

### 3. Authorization
- User ID verification for data access
- Owner verification for property modifications
- Booking verification for cancellations

### 4. Privacy
- User data stored locally
- No automatic data sharing
- Email verification for account security

---

## Performance Considerations

### 1. Database Optimization
- Indexed columns (id, userId, propertyId, etc.)
- Efficient queries with WHERE clauses
- Transaction batching for multiple operations
- Connection pooling through singleton pattern

### 2. UI Performance
- Lazy loading for property lists
- Image caching and optimization
- Pull-to-refresh for data updates
- Pagination for large datasets

### 3. Memory Management
- Proper disposal of controllers
- Stream and subscription cleanup
- Image memory optimization

---

## Scalability Path

### Current Architecture (Local)
- SQLite local database
- Single-device data storage
- No backend server

### Future Scalability
1. **Add Backend API**
   - RESTful API or GraphQL
   - Cloud database (Firebase, PostgreSQL, MongoDB)
   - Authentication server

2. **Real-time Features**
   - WebSocket for chat
   - Push notifications
   - Real-time booking updates

3. **Cloud Storage**
   - Image storage (AWS S3, Cloudinary)
   - Document storage
   - Backup and sync

4. **Analytics**
   - User behavior tracking
   - Property view analytics
   - Booking metrics

---

## Technology Stack Summary

| Layer | Technology | Version | Purpose |
|-------|-----------|---------|---------|
| Framework | Flutter | SDK 3.9.2+ | Cross-platform development |
| Language | Dart | ^3.9.2 | Programming language |
| Database | SQLite | via sqflite ^2.3.3+2 | Local data persistence |
| Navigation | Flutter Navigator | Built-in | Screen routing |
| UI | Material Design | Built-in | UI components |
| Image Handling | image_picker | ^1.1.2 | Camera/gallery access |
| URL Handling | url_launcher | ^6.3.1 | External links/calls |
| Internationalization | intl | ^0.19.0 | Date/time formatting |
| State Management | StatefulWidget | Built-in | Component state |
| Testing | flutter_test | Built-in | Unit/widget testing |
| Linting | flutter_lints | ^5.0.0 | Code quality |

---

## Deployment Architecture

```
┌────────────────────────────────────────────────────────────┐
│                    Deployment View                          │
│                                                             │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐        │
│  │   Android   │  │     iOS     │  │     Web     │        │
│  │    APK/     │  │     IPA     │  │   Browser   │        │
│  │    Bundle   │  │             │  │             │        │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘        │
│         │                │                │               │
│         └────────────────┴────────────────┘               │
│                          │                                │
│                          │                                │
│         ┌────────────────▼────────────────┐               │
│         │    Flutter Application          │               │
│         │    (Compiled Binaries)          │               │
│         └────────────────┬────────────────┘               │
│                          │                                │
│         ┌────────────────▼────────────────┐               │
│         │    Local Device Storage         │               │
│         │    • SQLite Database            │               │
│         │    • Image Cache                │               │
│         │    • App Preferences            │               │
│         └─────────────────────────────────┘               │
│                                                            │
└────────────────────────────────────────────────────────────┘
```

---

## Conclusion

This C4 model documentation provides a comprehensive architectural overview of the Property Management Application at multiple levels of abstraction:

1. **System Context**: Shows the application's place in its environment
2. **Container**: Describes the high-level technical building blocks
3. **Component**: Details the internal structure of the application
4. **Code**: Provides class-level implementation details

The architecture follows clean architecture principles with clear separation of concerns across presentation, business logic, and data layers. The local-first approach using SQLite provides a solid foundation that can be extended to include cloud services and real-time features in the future.

---

*Document Version: 1.0*  
*Last Updated: December 4, 2025*  
*Author: Iyadh Tabai DSI 32*
