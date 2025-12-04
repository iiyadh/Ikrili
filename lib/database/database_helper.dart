import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';
import '../models/property_model.dart';
import '../models/booking_model.dart';
import '../models/chat_model.dart';
import '../models/favorite_model.dart';
import '../models/notification_model.dart';
import '../models/payment_model.dart';
import '../models/search_filter_model.dart';
import '../models/settings_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('app_database.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        phone TEXT NOT NULL,
        password TEXT,
        profileImage TEXT,
        joinedDate TEXT NOT NULL,
        propertiesListed INTEGER DEFAULT 0,
        propertiesRented INTEGER DEFAULT 0,
        rating REAL DEFAULT 0.0,
        emailVerified INTEGER DEFAULT 0,
        resetToken TEXT,
        resetTokenExpiry TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL
      )
    ''');

    // Properties table
    await db.execute('''
      CREATE TABLE properties (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ownerId INTEGER NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        type TEXT NOT NULL,
        location TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        price REAL NOT NULL,
        bedrooms INTEGER NOT NULL,
        bathrooms INTEGER NOT NULL,
        area REAL NOT NULL,
        yearBuilt INTEGER NOT NULL,
        status TEXT DEFAULT 'available',
        images TEXT,
        amenities TEXT,
        isFeatured INTEGER DEFAULT 0,
        isAvailable INTEGER DEFAULT 1,
        viewCount INTEGER DEFAULT 0,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (ownerId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Bookings table
    await db.execute('''
      CREATE TABLE bookings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        propertyId INTEGER NOT NULL,
        bookingDate TEXT NOT NULL,
        bookingTime TEXT NOT NULL,
        guests INTEGER NOT NULL,
        purpose TEXT NOT NULL,
        notes TEXT,
        status TEXT DEFAULT 'pending',
        cancellationReason TEXT,
        cancellationDate TEXT,
        paymentId TEXT,
        amount REAL,
        paymentStatus TEXT,
        paymentMethod TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (propertyId) REFERENCES properties (id) ON DELETE CASCADE
      )
    ''');

    // Chats table
    await db.execute('''
      CREATE TABLE chats (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user1Id INTEGER NOT NULL,
        user2Id INTEGER NOT NULL,
        propertyId INTEGER,
        lastMessage TEXT,
        lastMessageTime TEXT,
        unreadCount INTEGER DEFAULT 0,
        isBlocked INTEGER DEFAULT 0,
        blockedBy INTEGER,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (user1Id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (user2Id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (propertyId) REFERENCES properties (id) ON DELETE SET NULL
      )
    ''');

    // Messages table
    await db.execute('''
      CREATE TABLE messages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        chatId INTEGER NOT NULL,
        senderId INTEGER NOT NULL,
        receiverId INTEGER NOT NULL,
        message TEXT NOT NULL,
        messageType TEXT DEFAULT 'text',
        mediaUrl TEXT,
        isRead INTEGER DEFAULT 0,
        readAt TEXT,
        isDeleted INTEGER DEFAULT 0,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (chatId) REFERENCES chats (id) ON DELETE CASCADE,
        FOREIGN KEY (senderId) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (receiverId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Favorites table
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        propertyId INTEGER NOT NULL,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (propertyId) REFERENCES properties (id) ON DELETE CASCADE,
        UNIQUE(userId, propertyId)
      )
    ''');

    // Notifications table
    await db.execute('''
      CREATE TABLE notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        type TEXT NOT NULL,
        referenceId INTEGER,
        referenceType TEXT,
        isRead INTEGER DEFAULT 0,
        readAt TEXT,
        actionUrl TEXT,
        data TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Payments table
    await db.execute('''
      CREATE TABLE payments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        bookingId INTEGER NOT NULL,
        userId INTEGER NOT NULL,
        amount REAL NOT NULL,
        currency TEXT DEFAULT 'USD',
        paymentMethod TEXT NOT NULL,
        status TEXT DEFAULT 'pending',
        transactionId TEXT,
        paymentGateway TEXT,
        paymentDetails TEXT,
        failureReason TEXT,
        paidAt TEXT,
        refundedAt TEXT,
        refundAmount REAL,
        refundReason TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (bookingId) REFERENCES bookings (id) ON DELETE CASCADE,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Search filters table
    await db.execute('''
      CREATE TABLE search_filters (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        filterName TEXT NOT NULL,
        location TEXT,
        propertyType TEXT,
        minPrice REAL,
        maxPrice REAL,
        minBedrooms INTEGER,
        maxBedrooms INTEGER,
        minBathrooms INTEGER,
        maxBathrooms INTEGER,
        minArea REAL,
        maxArea REAL,
        amenities TEXT,
        isSaved INTEGER DEFAULT 0,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Settings table
    await db.execute('''
      CREATE TABLE settings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL UNIQUE,
        pushNotifications INTEGER DEFAULT 1,
        emailNotifications INTEGER DEFAULT 1,
        smsNotifications INTEGER DEFAULT 0,
        bookingAlerts INTEGER DEFAULT 1,
        chatMessages INTEGER DEFAULT 1,
        propertyUpdates INTEGER DEFAULT 1,
        marketingEmails INTEGER DEFAULT 0,
        language TEXT DEFAULT 'English',
        currency TEXT DEFAULT 'USD',
        theme TEXT DEFAULT 'system',
        locationServices INTEGER DEFAULT 1,
        privacyLevel TEXT DEFAULT 'public',
        showProfile INTEGER DEFAULT 1,
        showPhoneNumber INTEGER DEFAULT 0,
        showEmail INTEGER DEFAULT 0,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Create indexes for better query performance
    await db.execute('CREATE INDEX idx_properties_ownerId ON properties(ownerId)');
    await db.execute('CREATE INDEX idx_properties_type ON properties(type)');
    await db.execute('CREATE INDEX idx_properties_location ON properties(location)');
    await db.execute('CREATE INDEX idx_bookings_userId ON bookings(userId)');
    await db.execute('CREATE INDEX idx_bookings_propertyId ON bookings(propertyId)');
    await db.execute('CREATE INDEX idx_bookings_status ON bookings(status)');
    await db.execute('CREATE INDEX idx_messages_chatId ON messages(chatId)');
    await db.execute('CREATE INDEX idx_favorites_userId ON favorites(userId)');
    await db.execute('CREATE INDEX idx_notifications_userId ON notifications(userId)');
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }

  // Reset database (useful for development)
  Future<void> deleteDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app_database.db');
    await databaseFactory.deleteDatabase(path);
    _database = null;
  }

  // ========== USER OPERATIONS ==========

  Future<int> createUser(User user) async {
    final db = await database;
    return await db.insert('users', user.toMap());
  }

  Future<User?> getUserById(int id) async {
    final db = await database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return User.fromMap(maps.first);
  }

  Future<User?> getUserByEmail(String email) async {
    final db = await database;
    final maps = await db.query('users', where: 'email = ?', whereArgs: [email]);
    if (maps.isEmpty) return null;
    return User.fromMap(maps.first);
  }

  Future<List<User>> getAllUsers() async {
    final db = await database;
    final maps = await db.query('users', orderBy: 'createdAt DESC');
    return List.generate(maps.length, (i) => User.fromMap(maps[i]));
  }

  Future<int> updateUser(User user) async {
    final db = await database;
    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> deleteUser(int id) async {
    final db = await database;
    return await db.delete('users', where: 'id = ?', whereArgs: [id]);
  }

  // ========== PROPERTY OPERATIONS ==========

  Future<int> createProperty(Property property) async {
    final db = await database;
    return await db.insert('properties', property.toMap());
  }

  Future<Property?> getPropertyById(int id) async {
    final db = await database;
    final maps = await db.query('properties', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Property.fromMap(maps.first);
  }

  Future<List<Property>> getAllProperties() async {
    final db = await database;
    final maps = await db.query('properties', orderBy: 'createdAt DESC');
    return List.generate(maps.length, (i) => Property.fromMap(maps[i]));
  }

  Future<List<Property>> getPropertiesByOwner(int ownerId) async {
    final db = await database;
    final maps = await db.query(
      'properties',
      where: 'ownerId = ?',
      whereArgs: [ownerId],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Property.fromMap(maps[i]));
  }

  Future<List<Property>> getFeaturedProperties() async {
    final db = await database;
    final maps = await db.query(
      'properties',
      where: 'isFeatured = ? AND isAvailable = ?',
      whereArgs: [1, 1],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Property.fromMap(maps[i]));
  }

  Future<List<Property>> searchProperties({
    String? location,
    String? type,
    double? minPrice,
    double? maxPrice,
    int? minBedrooms,
    int? maxBedrooms,
  }) async {
    final db = await database;
    String whereClause = 'isAvailable = ?';
    List<dynamic> whereArgs = [1];

    if (location != null && location.isNotEmpty) {
      whereClause += ' AND location LIKE ?';
      whereArgs.add('%$location%');
    }
    if (type != null && type.isNotEmpty) {
      whereClause += ' AND type = ?';
      whereArgs.add(type);
    }
    if (minPrice != null) {
      whereClause += ' AND price >= ?';
      whereArgs.add(minPrice);
    }
    if (maxPrice != null) {
      whereClause += ' AND price <= ?';
      whereArgs.add(maxPrice);
    }
    if (minBedrooms != null) {
      whereClause += ' AND bedrooms >= ?';
      whereArgs.add(minBedrooms);
    }
    if (maxBedrooms != null) {
      whereClause += ' AND bedrooms <= ?';
      whereArgs.add(maxBedrooms);
    }

    final maps = await db.query(
      'properties',
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Property.fromMap(maps[i]));
  }

  Future<int> updateProperty(Property property) async {
    final db = await database;
    return await db.update(
      'properties',
      property.toMap(),
      where: 'id = ?',
      whereArgs: [property.id],
    );
  }

  Future<int> incrementPropertyViewCount(int propertyId) async {
    final db = await database;
    return await db.rawUpdate(
      'UPDATE properties SET viewCount = viewCount + 1 WHERE id = ?',
      [propertyId],
    );
  }

  Future<int> deleteProperty(int id) async {
    final db = await database;
    return await db.delete('properties', where: 'id = ?', whereArgs: [id]);
  }

  // ========== BOOKING OPERATIONS ==========

  Future<int> createBooking(Booking booking) async {
    final db = await database;
    return await db.insert('bookings', booking.toMap());
  }

  Future<Booking?> getBookingById(int id) async {
    final db = await database;
    final maps = await db.query('bookings', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Booking.fromMap(maps.first);
  }

  Future<List<Booking>> getBookingsByUser(int userId) async {
    final db = await database;
    final maps = await db.query(
      'bookings',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Booking.fromMap(maps[i]));
  }

  Future<List<Booking>> getBookingsByProperty(int propertyId) async {
    final db = await database;
    final maps = await db.query(
      'bookings',
      where: 'propertyId = ?',
      whereArgs: [propertyId],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Booking.fromMap(maps[i]));
  }

  Future<List<Booking>> getBookingsByStatus(int userId, String status) async {
    final db = await database;
    final maps = await db.query(
      'bookings',
      where: 'userId = ? AND status = ?',
      whereArgs: [userId, status],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Booking.fromMap(maps[i]));
  }

  Future<int> updateBooking(Booking booking) async {
    final db = await database;
    return await db.update(
      'bookings',
      booking.toMap(),
      where: 'id = ?',
      whereArgs: [booking.id],
    );
  }

  Future<int> cancelBooking(int bookingId, String reason) async {
    final db = await database;
    return await db.update(
      'bookings',
      {
        'status': 'cancelled',
        'cancellationReason': reason,
        'cancellationDate': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [bookingId],
    );
  }

  Future<int> deleteBooking(int id) async {
    final db = await database;
    return await db.delete('bookings', where: 'id = ?', whereArgs: [id]);
  }

  // ========== CHAT OPERATIONS ==========

  Future<int> createChat(Chat chat) async {
    final db = await database;
    return await db.insert('chats', chat.toMap());
  }

  Future<Chat?> getChatById(int id) async {
    final db = await database;
    final maps = await db.query('chats', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Chat.fromMap(maps.first);
  }

  Future<Chat?> getChatBetweenUsers(int user1Id, int user2Id) async {
    final db = await database;
    final maps = await db.query(
      'chats',
      where: '(user1Id = ? AND user2Id = ?) OR (user1Id = ? AND user2Id = ?)',
      whereArgs: [user1Id, user2Id, user2Id, user1Id],
    );
    if (maps.isEmpty) return null;
    return Chat.fromMap(maps.first);
  }

  Future<List<Chat>> getChatsByUser(int userId) async {
    final db = await database;
    final maps = await db.query(
      'chats',
      where: 'user1Id = ? OR user2Id = ?',
      whereArgs: [userId, userId],
      orderBy: 'lastMessageTime DESC',
    );
    return List.generate(maps.length, (i) => Chat.fromMap(maps[i]));
  }

  Future<int> updateChat(Chat chat) async {
    final db = await database;
    return await db.update(
      'chats',
      chat.toMap(),
      where: 'id = ?',
      whereArgs: [chat.id],
    );
  }

  Future<int> deleteChat(int id) async {
    final db = await database;
    return await db.delete('chats', where: 'id = ?', whereArgs: [id]);
  }

  // ========== MESSAGE OPERATIONS ==========

  Future<int> createMessage(Message message) async {
    final db = await database;
    final messageId = await db.insert('messages', message.toMap());
    
    // Update chat with last message
    await db.update(
      'chats',
      {
        'lastMessage': message.message,
        'lastMessageTime': message.createdAt.toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [message.chatId],
    );
    
    return messageId;
  }

  Future<List<Message>> getMessagesByChat(int chatId) async {
    final db = await database;
    final maps = await db.query(
      'messages',
      where: 'chatId = ? AND isDeleted = ?',
      whereArgs: [chatId, 0],
      orderBy: 'createdAt ASC',
    );
    return List.generate(maps.length, (i) => Message.fromMap(maps[i]));
  }

  Future<int> markMessageAsRead(int messageId) async {
    final db = await database;
    return await db.update(
      'messages',
      {
        'isRead': 1,
        'readAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [messageId],
    );
  }

  Future<int> markChatMessagesAsRead(int chatId, int userId) async {
    final db = await database;
    return await db.update(
      'messages',
      {
        'isRead': 1,
        'readAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'chatId = ? AND receiverId = ? AND isRead = ?',
      whereArgs: [chatId, userId, 0],
    );
  }

  Future<int> getUnreadMessageCount(int chatId, int userId) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM messages WHERE chatId = ? AND receiverId = ? AND isRead = ?',
      [chatId, userId, 0],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> deleteMessage(int id) async {
    final db = await database;
    return await db.update(
      'messages',
      {'isDeleted': 1, 'updatedAt': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ========== FAVORITE OPERATIONS ==========

  Future<int> addFavorite(Favorite favorite) async {
    final db = await database;
    return await db.insert('favorites', favorite.toMap());
  }

  Future<bool> isFavorite(int userId, int propertyId) async {
    final db = await database;
    final maps = await db.query(
      'favorites',
      where: 'userId = ? AND propertyId = ?',
      whereArgs: [userId, propertyId],
    );
    return maps.isNotEmpty;
  }

  Future<List<Favorite>> getFavoritesByUser(int userId) async {
    final db = await database;
    final maps = await db.query(
      'favorites',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Favorite.fromMap(maps[i]));
  }

  Future<List<Property>> getFavoriteProperties(int userId) async {
    final db = await database;
    final maps = await db.rawQuery('''
      SELECT p.* FROM properties p
      INNER JOIN favorites f ON p.id = f.propertyId
      WHERE f.userId = ?
      ORDER BY f.createdAt DESC
    ''', [userId]);
    return List.generate(maps.length, (i) => Property.fromMap(maps[i]));
  }

  Future<int> removeFavorite(int userId, int propertyId) async {
    final db = await database;
    return await db.delete(
      'favorites',
      where: 'userId = ? AND propertyId = ?',
      whereArgs: [userId, propertyId],
    );
  }

  // ========== NOTIFICATION OPERATIONS ==========

  Future<int> createNotification(NotificationModel notification) async {
    final db = await database;
    return await db.insert('notifications', notification.toMap());
  }

  Future<List<NotificationModel>> getNotificationsByUser(int userId) async {
    final db = await database;
    final maps = await db.query(
      'notifications',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => NotificationModel.fromMap(maps[i]));
  }

  Future<List<NotificationModel>> getUnreadNotifications(int userId) async {
    final db = await database;
    final maps = await db.query(
      'notifications',
      where: 'userId = ? AND isRead = ?',
      whereArgs: [userId, 0],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => NotificationModel.fromMap(maps[i]));
  }

  Future<int> getUnreadNotificationCount(int userId) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM notifications WHERE userId = ? AND isRead = ?',
      [userId, 0],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> markNotificationAsRead(int notificationId) async {
    final db = await database;
    return await db.update(
      'notifications',
      {
        'isRead': 1,
        'readAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [notificationId],
    );
  }

  Future<int> markAllNotificationsAsRead(int userId) async {
    final db = await database;
    return await db.update(
      'notifications',
      {
        'isRead': 1,
        'readAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'userId = ? AND isRead = ?',
      whereArgs: [userId, 0],
    );
  }

  Future<int> deleteNotification(int id) async {
    final db = await database;
    return await db.delete('notifications', where: 'id = ?', whereArgs: [id]);
  }

  // ========== PAYMENT OPERATIONS ==========

  Future<int> createPayment(Payment payment) async {
    final db = await database;
    return await db.insert('payments', payment.toMap());
  }

  Future<Payment?> getPaymentById(int id) async {
    final db = await database;
    final maps = await db.query('payments', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return Payment.fromMap(maps.first);
  }

  Future<Payment?> getPaymentByBooking(int bookingId) async {
    final db = await database;
    final maps = await db.query(
      'payments',
      where: 'bookingId = ?',
      whereArgs: [bookingId],
    );
    if (maps.isEmpty) return null;
    return Payment.fromMap(maps.first);
  }

  Future<List<Payment>> getPaymentsByUser(int userId) async {
    final db = await database;
    final maps = await db.query(
      'payments',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Payment.fromMap(maps[i]));
  }

  Future<int> updatePayment(Payment payment) async {
    final db = await database;
    return await db.update(
      'payments',
      payment.toMap(),
      where: 'id = ?',
      whereArgs: [payment.id],
    );
  }

  Future<int> updatePaymentStatus(int paymentId, String status) async {
    final db = await database;
    final updateData = {
      'status': status,
      'updatedAt': DateTime.now().toIso8601String(),
    };
    if (status == 'completed') {
      updateData['paidAt'] = DateTime.now().toIso8601String();
    }
    return await db.update(
      'payments',
      updateData,
      where: 'id = ?',
      whereArgs: [paymentId],
    );
  }

  // ========== SEARCH FILTER OPERATIONS ==========

  Future<int> createSearchFilter(SearchFilter filter) async {
    final db = await database;
    return await db.insert('search_filters', filter.toMap());
  }

  Future<List<SearchFilter>> getSavedFilters(int userId) async {
    final db = await database;
    final maps = await db.query(
      'search_filters',
      where: 'userId = ? AND isSaved = ?',
      whereArgs: [userId, 1],
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => SearchFilter.fromMap(maps[i]));
  }

  Future<int> updateSearchFilter(SearchFilter filter) async {
    final db = await database;
    return await db.update(
      'search_filters',
      filter.toMap(),
      where: 'id = ?',
      whereArgs: [filter.id],
    );
  }

  Future<int> deleteSearchFilter(int id) async {
    final db = await database;
    return await db.delete('search_filters', where: 'id = ?', whereArgs: [id]);
  }

  // ========== SETTINGS OPERATIONS ==========

  Future<int> createSettings(Settings settings) async {
    final db = await database;
    return await db.insert('settings', settings.toMap());
  }

  Future<Settings?> getSettingsByUser(int userId) async {
    final db = await database;
    final maps = await db.query('settings', where: 'userId = ?', whereArgs: [userId]);
    if (maps.isEmpty) return null;
    return Settings.fromMap(maps.first);
  }

  Future<int> updateSettings(Settings settings) async {
    final db = await database;
    return await db.update(
      'settings',
      settings.toMap(),
      where: 'userId = ?',
      whereArgs: [settings.userId],
    );
  }

  Future<int> deleteSettings(int userId) async {
    final db = await database;
    return await db.delete('settings', where: 'userId = ?', whereArgs: [userId]);
  }
}
