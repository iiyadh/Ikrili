import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  @override
  _NotificationsScreenState createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  List<Map<String, dynamic>> _notifications = [
    {
      'id': 1,
      'type': 'booking',
      'title': 'Booking Confirmed',
      'message': 'Your booking for Modern Apartment has been confirmed',
      'time': '10 minutes ago',
      'read': false,
      'icon': Icons.calendar_today,
      'color': Colors.green,
    },
    {
      'id': 2,
      'type': 'message',
      'title': 'New Message',
      'message': 'Sarah Johnson sent you a message',
      'time': '2 hours ago',
      'read': false,
      'icon': Icons.message,
      'color': Colors.blue,
    },
    {
      'id': 3,
      'type': 'property',
      'title': 'Property Viewed',
      'message': 'Your property "Luxury Villa" was viewed 15 times today',
      'time': '1 day ago',
      'read': true,
      'icon': Icons.remove_red_eye,
      'color': Colors.orange,
    },
    {
      'id': 4,
      'type': 'payment',
      'title': 'Payment Received',
      'message': 'Payment of \$1200 received for Downtown Apartment',
      'time': '2 days ago',
      'read': true,
      'icon': Icons.payment,
      'color': Colors.green,
    },
    {
      'id': 5,
      'type': 'system',
      'title': 'App Update',
      'message': 'New version 2.0.0 is available. Update now!',
      'time': '3 days ago',
      'read': true,
      'icon': Icons.system_update,
      'color': Colors.purple,
    },
    {
      'id': 6,
      'type': 'promotion',
      'title': 'Special Offer',
      'message': '50% off on premium listings this weekend',
      'time': '1 week ago',
      'read': true,
      'icon': Icons.local_offer,
      'color': Colors.red,
    },
  ];

  bool _showUnreadOnly = false;
  List<String> _selectedTypes = ['booking', 'message', 'property', 'payment'];

  final Map<String, String> _notificationTypes = {
    'booking': 'Bookings',
    'message': 'Messages',
    'property': 'Properties',
    'payment': 'Payments',
    'system': 'System',
    'promotion': 'Promotions',
  };

  List<Map<String, dynamic>> get _filteredNotifications {
    var filtered = _notifications;

    if (_showUnreadOnly) {
      filtered = filtered.where((n) => !n['read']).toList();
    }

    if (_selectedTypes.isNotEmpty) {
      filtered = filtered.where((n) => _selectedTypes.contains(n['type'])).toList();
    }

    return filtered;
  }

  void _markAsRead(int id) {
    setState(() {
      final notification = _notifications.firstWhere((n) => n['id'] == id);
      notification['read'] = true;
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification['read'] = true;
      }
    });
  }

  void _clearAll() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear All Notifications'),
        content: Text('Are you sure you want to clear all notifications?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => _notifications.clear());
              Navigator.pop(context);
            },
            child: Text('Clear All', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n['read']).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: Text(
                'Mark all as read',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Filters
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.grey[50],
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$unreadCount unread notifications',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Switch(
                      value: _showUnreadOnly,
                      onChanged: (value) {
                        setState(() => _showUnreadOnly = value);
                      },
                    ),
                    Text('Unread only'),
                  ],
                ),
                SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _notificationTypes.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(entry.value),
                          selected: _selectedTypes.contains(entry.key),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedTypes.add(entry.key);
                              } else {
                                _selectedTypes.remove(entry.key);
                              }
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // Notifications List
          Expanded(
            child: _filteredNotifications.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_none, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 20),
                  Text(
                    'No notifications',
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 10),
                  Text(
                    _showUnreadOnly
                        ? 'You have no unread notifications'
                        : 'All caught up!',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: _filteredNotifications.length,
              itemBuilder: (context, index) {
                return _buildNotificationCard(_filteredNotifications[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: _notifications.isNotEmpty
          ? FloatingActionButton(
        onPressed: _clearAll,
        child: Icon(Icons.delete_sweep),
        backgroundColor: Colors.red,
      )
          : null,
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    return Dismissible(
      key: ValueKey(notification['id']),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        setState(() {
          _notifications.removeWhere((n) => n['id'] == notification['id']);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Notification removed')),
        );
      },
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        color: notification['read'] ? Colors.white : Colors.blue[50],
        child: ListTile(
          contentPadding: EdgeInsets.all(16),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: notification['color'].withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(notification['icon'], color: notification['color']),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      notification['title'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: notification['read'] ? Colors.grey[800] : Colors.blue,
                      ),
                    ),
                  ),
                  if (!notification['read'])
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 4),
              Text(
                notification['message'],
                style: TextStyle(color: Colors.grey[700]),
              ),
            ],
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  notification['time'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                if (!notification['read'])
                  TextButton(
                    onPressed: () => _markAsRead(notification['id']),
                    child: Text(
                      'Mark as read',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
              ],
            ),
          ),
          onTap: () {
            if (!notification['read']) {
              _markAsRead(notification['id']);
            }
            // Handle notification tap based on type
            switch (notification['type']) {
              case 'booking':
              // Navigate to booking details
                break;
              case 'message':
              // Navigate to chat
                break;
              case 'property':
              // Navigate to property details
                break;
            }
          },
        ),
      ),
    );
  }
}