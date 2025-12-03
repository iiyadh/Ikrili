import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';
import 'chat_conversation_screen.dart';

class ChatListScreen extends StatefulWidget {
  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  List<Map<String, dynamic>> _chats = [
    {
      'id': 1,
      'name': 'John Smith',
      'lastMessage': 'Is the property still available?',
      'time': '10:30 AM',
      'unread': 2,
      'image': '👨',
    },
    {
      'id': 2,
      'name': 'Sarah Johnson',
      'lastMessage': 'Thank you for your response!',
      'time': 'Yesterday',
      'unread': 0,
      'image': '👩',
    },
    {
      'id': 3,
      'name': 'Mike Wilson',
      'lastMessage': 'Can we schedule a visit tomorrow?',
      'time': '2 days ago',
      'unread': 1,
      'image': '👨‍💼',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _chats.length,
        itemBuilder: (context, index) {
          final chat = _chats[index];
          return _buildChatItem(chat);
        },
      ),
    );
  }

  Widget _buildChatItem(Map<String, dynamic> chat) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatConversationScreen(
                userName: chat['name'],
              ),
            ),
          );
        },
        leading: CircleAvatar(
          radius: 25,
          child: Text(chat['image'], style: TextStyle(fontSize: 20)),
        ),
        title: Text(
          chat['name'],
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          chat['lastMessage'],
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              chat['time'],
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 4),
            if (chat['unread'] > 0)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${chat['unread']}',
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