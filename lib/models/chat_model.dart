class Chat {
  final int? id;
  final int user1Id;
  final int user2Id;
  final int? propertyId;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final bool isBlocked;
  final int? blockedBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  Chat({
    this.id,
    required this.user1Id,
    required this.user2Id,
    this.propertyId,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.isBlocked = false,
    this.blockedBy,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user1Id': user1Id,
      'user2Id': user2Id,
      'propertyId': propertyId,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime?.toIso8601String(),
      'unreadCount': unreadCount,
      'isBlocked': isBlocked ? 1 : 0,
      'blockedBy': blockedBy,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Chat.fromMap(Map<String, dynamic> map) {
    return Chat(
      id: map['id'],
      user1Id: map['user1Id'],
      user2Id: map['user2Id'],
      propertyId: map['propertyId'],
      lastMessage: map['lastMessage'],
      lastMessageTime: map['lastMessageTime'] != null
          ? DateTime.parse(map['lastMessageTime'])
          : null,
      unreadCount: map['unreadCount'] ?? 0,
      isBlocked: map['isBlocked'] == 1,
      blockedBy: map['blockedBy'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Chat copyWith({
    int? id,
    int? user1Id,
    int? user2Id,
    int? propertyId,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
    bool? isBlocked,
    int? blockedBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Chat(
      id: id ?? this.id,
      user1Id: user1Id ?? this.user1Id,
      user2Id: user2Id ?? this.user2Id,
      propertyId: propertyId ?? this.propertyId,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      isBlocked: isBlocked ?? this.isBlocked,
      blockedBy: blockedBy ?? this.blockedBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class Message {
  final int? id;
  final int chatId;
  final int senderId;
  final int receiverId;
  final String message;
  final String messageType;
  final String? mediaUrl;
  final bool isRead;
  final DateTime? readAt;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  Message({
    this.id,
    required this.chatId,
    required this.senderId,
    required this.receiverId,
    required this.message,
    this.messageType = 'text',
    this.mediaUrl,
    this.isRead = false,
    this.readAt,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'chatId': chatId,
      'senderId': senderId,
      'receiverId': receiverId,
      'message': message,
      'messageType': messageType,
      'mediaUrl': mediaUrl,
      'isRead': isRead ? 1 : 0,
      'readAt': readAt?.toIso8601String(),
      'isDeleted': isDeleted ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      id: map['id'],
      chatId: map['chatId'],
      senderId: map['senderId'],
      receiverId: map['receiverId'],
      message: map['message'],
      messageType: map['messageType'] ?? 'text',
      mediaUrl: map['mediaUrl'],
      isRead: map['isRead'] == 1,
      readAt: map['readAt'] != null ? DateTime.parse(map['readAt']) : null,
      isDeleted: map['isDeleted'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Message copyWith({
    int? id,
    int? chatId,
    int? senderId,
    int? receiverId,
    String? message,
    String? messageType,
    String? mediaUrl,
    bool? isRead,
    DateTime? readAt,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Message(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      message: message ?? this.message,
      messageType: messageType ?? this.messageType,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      isRead: isRead ?? this.isRead,
      readAt: readAt ?? this.readAt,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
