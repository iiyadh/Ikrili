import 'package:flutter/material.dart';
import 'chat_conversation_screen.dart';
import '../../services/chat_service.dart';
import '../../models/chat_model.dart';
import '../../models/user_model.dart';
import '../../database/database_helper.dart';
import 'package:intl/intl.dart';

class ChatListScreen extends StatefulWidget {
  final int currentUserId;

  ChatListScreen({required this.currentUserId});

  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final ChatService _chatService = ChatService();
  final DatabaseHelper _db = DatabaseHelper.instance;
  List<Chat> _chats = [];
  Map<int, User> _users = {};
  Map<int, int> _unreadCounts = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadChats();
  }

  Future<void> _loadChats() async {
    setState(() => _isLoading = true);
    
    try {
      final chats = await _chatService.getUserChats(widget.currentUserId);
      
      // Load user details and unread counts for each chat
      for (var chat in chats) {
        final otherUserId = chat.user1Id == widget.currentUserId 
            ? chat.user2Id 
            : chat.user1Id;
        
        final user = await _db.getUserById(otherUserId);
        if (user != null) {
          _users[otherUserId] = user;
        }
        
        final unreadCount = await _chatService.getUnreadCount(
          chat.id!, 
          widget.currentUserId
        );
        _unreadCounts[chat.id!] = unreadCount;
      }
      
      setState(() {
        _chats = chats;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load chats: $e')),
      );
    }
  }

  String _formatTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inDays == 0) {
      return DateFormat('HH:mm').format(dateTime);
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return DateFormat('MMM dd').format(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _chats.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.chat_bubble_outline, size: 80, color: Colors.grey[400]),
                      SizedBox(height: 20),
                      Text(
                        'No chats yet',
                        style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Start a conversation',
                        style: TextStyle(color: Colors.grey[500]),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadChats,
                  child: ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: _chats.length,
                    itemBuilder: (context, index) {
                      final chat = _chats[index];
                      return _buildChatItem(chat);
                    },
                  ),
                ),
    );
  }

  Widget _buildChatItem(Chat chat) {
    final otherUserId = chat.user1Id == widget.currentUserId 
        ? chat.user2Id 
        : chat.user1Id;
    final otherUser = _users[otherUserId];
    final unreadCount = _unreadCounts[chat.id] ?? 0;

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: () async {
          if (otherUser != null) {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatConversationScreen(
                  chatId: chat.id!,
                  currentUserId: widget.currentUserId,
                  otherUserId: otherUserId,
                  userName: otherUser.name,
                ),
              ),
            );
            _loadChats(); // Refresh after returning
          }
        },
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: Colors.blue[100],
          child: otherUser?.profileImage != null
              ? ClipOval(child: Image.network(otherUser!.profileImage!))
              : Text(
                  otherUser?.name.substring(0, 1).toUpperCase() ?? '?',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
        ),
        title: Text(
          otherUser?.name ?? 'Unknown User',
          style: TextStyle(
            fontWeight: unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          chat.lastMessage ?? 'No messages yet',
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextStyle(
            fontWeight: unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatTime(chat.lastMessageTime),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 4),
            if (unreadCount > 0)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$unreadCount',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}