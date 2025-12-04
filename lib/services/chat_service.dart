import '../database/database_helper.dart';
import '../models/chat_model.dart';

class ChatService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Create or get chat between two users
  Future<Map<String, dynamic>> getOrCreateChat({
    required int user1Id,
    required int user2Id,
    int? propertyId,
  }) async {
    try {
      // Check if chat already exists
      Chat? existingChat = await _db.getChatBetweenUsers(user1Id, user2Id);
      
      if (existingChat != null) {
        return {
          'success': true,
          'message': 'Chat retrieved',
          'chat': existingChat
        };
      }

      // Create new chat
      final now = DateTime.now();
      final chat = Chat(
        user1Id: user1Id,
        user2Id: user2Id,
        propertyId: propertyId,
        createdAt: now,
        updatedAt: now,
      );

      final chatId = await _db.createChat(chat);
      final newChat = chat.copyWith(id: chatId);
      
      return {
        'success': true,
        'message': 'Chat created successfully',
        'chat': newChat
      };
    } catch (e) {
      return {'success': false, 'message': 'Failed to create chat: $e'};
    }
  }

  // Get chat by ID
  Future<Chat?> getChatById(int id) async {
    try {
      return await _db.getChatById(id);
    } catch (e) {
      return null;
    }
  }

  // Get all chats for a user
  Future<List<Chat>> getUserChats(int userId) async {
    try {
      return await _db.getChatsByUser(userId);
    } catch (e) {
      return [];
    }
  }

  // Send a message
  Future<Map<String, dynamic>> sendMessage({
    required int chatId,
    required int senderId,
    required int receiverId,
    required String message,
    String messageType = 'text',
    String? mediaUrl,
  }) async {
    try {
      final now = DateTime.now();
      final msg = Message(
        chatId: chatId,
        senderId: senderId,
        receiverId: receiverId,
        message: message,
        messageType: messageType,
        mediaUrl: mediaUrl,
        createdAt: now,
        updatedAt: now,
      );

      final messageId = await _db.createMessage(msg);
      
      return {
        'success': true,
        'message': 'Message sent successfully',
        'messageId': messageId
      };
    } catch (e) {
      return {'success': false, 'message': 'Failed to send message: $e'};
    }
  }

  // Get messages for a chat
  Future<List<Message>> getChatMessages(int chatId) async {
    try {
      return await _db.getMessagesByChat(chatId);
    } catch (e) {
      return [];
    }
  }

  // Mark message as read
  Future<Map<String, dynamic>> markMessageAsRead(int messageId) async {
    try {
      await _db.markMessageAsRead(messageId);
      
      return {'success': true, 'message': 'Message marked as read'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to mark message as read: $e'};
    }
  }

  // Mark all chat messages as read
  Future<Map<String, dynamic>> markChatAsRead(int chatId, int userId) async {
    try {
      await _db.markChatMessagesAsRead(chatId, userId);
      
      return {'success': true, 'message': 'All messages marked as read'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to mark messages as read: $e'};
    }
  }

  // Get unread message count for a chat
  Future<int> getUnreadCount(int chatId, int userId) async {
    try {
      return await _db.getUnreadMessageCount(chatId, userId);
    } catch (e) {
      return 0;
    }
  }

  // Delete a message
  Future<Map<String, dynamic>> deleteMessage(int messageId) async {
    try {
      await _db.deleteMessage(messageId);
      
      return {'success': true, 'message': 'Message deleted successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to delete message: $e'};
    }
  }

  // Block/Unblock chat
  Future<Map<String, dynamic>> toggleBlockChat(int chatId, int userId, bool block) async {
    try {
      final chat = await _db.getChatById(chatId);
      if (chat == null) {
        return {'success': false, 'message': 'Chat not found'};
      }

      final updated = chat.copyWith(
        isBlocked: block,
        blockedBy: block ? userId : null,
        updatedAt: DateTime.now(),
      );
      await _db.updateChat(updated);
      
      return {
        'success': true,
        'message': block ? 'Chat blocked successfully' : 'Chat unblocked successfully'
      };
    } catch (e) {
      return {'success': false, 'message': 'Failed to update chat: $e'};
    }
  }

  // Delete chat
  Future<Map<String, dynamic>> deleteChat(int chatId) async {
    try {
      await _db.deleteChat(chatId);
      
      return {'success': true, 'message': 'Chat deleted successfully'};
    } catch (e) {
      return {'success': false, 'message': 'Failed to delete chat: $e'};
    }
  }
}
