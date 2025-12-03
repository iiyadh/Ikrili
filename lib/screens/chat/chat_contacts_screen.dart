import 'package:flutter/material.dart';

class ChatContactsScreen extends StatefulWidget {
  @override
  _ChatContactsScreenState createState() => _ChatContactsScreenState();
}

class _ChatContactsScreenState extends State<ChatContactsScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _contacts = [
    {
      'id': 1,
      'name': 'John Smith',
      'role': 'Property Owner',
      'online': true,
      'lastSeen': '2 min ago',
      'unread': 2,
      'image': '👨',
      'properties': 3,
    },
    {
      'id': 2,
      'name': 'Sarah Johnson',
      'role': 'Property Agent',
      'online': true,
      'lastSeen': 'Online',
      'unread': 0,
      'image': '👩',
      'properties': 12,
    },
    {
      'id': 3,
      'name': 'Mike Wilson',
      'role': 'Property Buyer',
      'online': false,
      'lastSeen': '2 hours ago',
      'unread': 1,
      'image': '👨‍💼',
      'properties': 0,
    },
    {
      'id': 4,
      'name': 'Emma Davis',
      'role': 'Property Manager',
      'online': true,
      'lastSeen': 'Online',
      'unread': 0,
      'image': '👩‍💼',
      'properties': 8,
    },
    {
      'id': 5,
      'name': 'Robert Brown',
      'role': 'Property Owner',
      'online': false,
      'lastSeen': '1 day ago',
      'unread': 0,
      'image': '👴',
      'properties': 2,
    },
    {
      'id': 6,
      'name': 'Lisa Anderson',
      'role': 'Real Estate Agent',
      'online': true,
      'lastSeen': 'Online',
      'unread': 5,
      'image': '👩',
      'properties': 25,
    },
  ];

  List<Map<String, dynamic>> _recentContacts = [
    {
      'id': 7,
      'name': 'Support Team',
      'role': 'Customer Support',
      'online': true,
      'image': '🛟',
    },
    {
      'id': 8,
      'name': 'Property Alerts',
      'role': 'System',
      'online': true,
      'image': '🔔',
    },
  ];

  List<Map<String, dynamic>> get _filteredContacts {
    if (_searchController.text.isEmpty) {
      return _contacts;
    }
    final query = _searchController.text.toLowerCase();
    return _contacts.where((contact) {
      return contact['name'].toLowerCase().contains(query) ||
          contact['role'].toLowerCase().contains(query);
    }).toList();
  }

  void _startNewChat() {
    // Show dialog to select contact or start new chat
  }

  void _createGroupChat() {
    // Navigate to group creation
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts'),
        actions: [
          IconButton(
            icon: Icon(Icons.group_add),
            onPressed: _createGroupChat,
          ),
          IconButton(
            icon: Icon(Icons.person_add),
            onPressed: _startNewChat,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search contacts...',
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                    icon: Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                  )
                      : null,
                ),
                onChanged: (value) => setState(() {}),
              ),
            ),
          ),

          // Recent Contacts
          if (_searchController.text.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    'Recent',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text('See All'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Container(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: _recentContacts.map((contact) {
                  return _buildRecentContact(contact);
                }).toList(),
              ),
            ),
            SizedBox(height: 16),
          ],

          // Contacts List Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  'All Contacts',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Text(
                  '${_filteredContacts.length} contacts',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),

          // Contacts List
          Expanded(
            child: _filteredContacts.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_alt_outlined, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 20),
                  Text(
                    'No contacts found',
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Try a different search term',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredContacts.length,
              itemBuilder: (context, index) {
                return _buildContactCard(_filteredContacts[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _startNewChat,
        child: Icon(Icons.chat),
      ),
    );
  }

  Widget _buildRecentContact(Map<String, dynamic> contact) {
    return Container(
      width: 80,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 30,
                child: Text(
                  contact['image'],
                  style: TextStyle(fontSize: 24),
                ),
              ),
              if (contact['online'])
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            contact['name'],
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            contact['role'],
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: Colors.grey[600]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(Map<String, dynamic> contact) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: EdgeInsets.all(12),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 25,
              child: Text(
                contact['image'],
                style: TextStyle(fontSize: 20),
              ),
            ),
            if (contact['online'])
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                contact['name'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            if (contact['unread'] > 0)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${contact['unread']}',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(contact['role']),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.home_work, size: 12, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  '${contact['properties']} properties',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Spacer(),
                Text(
                  contact['online'] ? 'Online' : contact['lastSeen'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              child: Text('Start Chat'),
              value: 'chat',
            ),
            PopupMenuItem(
              child: Text('View Profile'),
              value: 'profile',
            ),
            PopupMenuItem(
              child: Text('Block'),
              value: 'block',
            ),
          ],
        ),
        onTap: () {
          // Navigate to chat with this contact
        },
      ),
    );
  }
}