import 'package:flutter/material.dart';
import '../../services/chat_service.dart';
import '../../models/chat_model.dart';

class ChatMediaScreen extends StatefulWidget {
  final int chatId;
  final String userName;

  ChatMediaScreen({required this.chatId, required this.userName});

  @override
  _ChatMediaScreenState createState() => _ChatMediaScreenState();
}

class _ChatMediaScreenState extends State<ChatMediaScreen> {
  final ChatService _chatService = ChatService();
  int _selectedTab = 0; // 0: Photos, 1: Videos, 2: Documents, 3: Links
  bool _isLoading = true;
  
  List<Message> _allMessages = [];
  List<Map<String, dynamic>> _photos = [];
  List<Map<String, dynamic>> _videos = [];
  List<Map<String, dynamic>> _documents = [];
  List<Map<String, dynamic>> _links = [];

  @override
  void initState() {
    super.initState();
    _loadMedia();
  }

  Future<void> _loadMedia() async {
    setState(() => _isLoading = true);
    
    try {
      final messages = await _chatService.getChatMessages(widget.chatId);
      
      // Filter messages by type
      final photos = <Map<String, dynamic>>[];
      final videos = <Map<String, dynamic>>[];
      final documents = <Map<String, dynamic>>[];
      final links = <Map<String, dynamic>>[];
      
      for (var message in messages) {
        if (message.mediaUrl != null && message.mediaUrl!.isNotEmpty) {
          final mediaData = {
            'id': message.id,
            'url': message.mediaUrl,
            'date': _formatDate(message.createdAt),
            'sender': message.senderId.toString(),
            'type': message.messageType,
          };
          
          switch (message.messageType) {
            case 'image':
              photos.add(mediaData);
              break;
            case 'video':
              videos.add({...mediaData, 'duration': '0:00'});
              break;
            case 'document':
              documents.add({
                ...mediaData,
                'name': message.message,
                'size': 'Unknown',
              });
              break;
            case 'link':
              links.add({
                ...mediaData,
                'title': message.message,
              });
              break;
          }
        }
      }
      
      setState(() {
        _allMessages = messages;
        _photos = photos;
        _videos = videos;
        _documents = documents;
        _links = links;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load media: $e')),
      );
    }
  }

  String _formatDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 30) {
      return '${difference.inDays} days ago';
    } else {
      return '${dateTime.month}/${dateTime.day}';
    }
  }

  // Keep old mock data for demo purposes if no real data
  final List<Map<String, dynamic>> _mockPhotos = [
    {
      'id': 1,
      'url': 'photo1',
      'date': 'Today',
      'sender': 'You',
      'type': 'image',
    },
    {
      'id': 2,
      'url': 'photo2',
      'date': 'Yesterday',
      'sender': "Iyadh",
      'type': 'image',
    },
    {
      'id': 3,
      'url': 'photo3',
      'date': 'Jan 10',
      'sender': 'You',
      'type': 'image',
    },
  ];

  final List<Map<String, dynamic>> _videos = [
    {
      'id': 4,
      'url': 'video1',
      'date': 'Jan 8',
      'sender': "Iyadh",
      'duration': '0:45',
      'type': 'video',
    },
  ];

  final List<Map<String, dynamic>> _documents = [
    {
      'id': 5,
      'name': 'Property Details.pdf',
      'size': '2.4 MB',
      'date': 'Jan 5',
      'sender': 'You',
      'type': 'document',
    },
    {
      'id': 6,
      'name': 'Contract.docx',
      'size': '1.8 MB',
      'date': 'Jan 3',
      'sender': "Iyadh",
      'type': 'document',
    },
  ];

  final List<Map<String, dynamic>> _links = [
    {
      'id': 7,
      'title': 'Property Listing',
      'url': 'https://propertyapp.com/listing123',
      'date': 'Jan 2',
      'sender': 'You',
      'type': 'link',
    },
  ];

  List<Map<String, dynamic>> get _currentList {
    switch (_selectedTab) {
      case 0: return _photos;
      case 1: return _videos;
      case 2: return _documents;
      case 3: return _links;
      default: return _photos;
    }
  }

  String get _emptyMessage {
    switch (_selectedTab) {
      case 0: return 'No photos shared';
      case 1: return 'No videos shared';
      case 2: return 'No documents shared';
      case 3: return 'No links shared';
      default: return 'No media';
    }
  }

  void _downloadMedia(Map<String, dynamic> media) {
    // Download media
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Downloading ${media['name'] ?? 'media'}')),
    );
  }

  void _deleteMedia(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Media'),
        content: Text('Are you sure you want to delete this media?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Remove from all lists
              _photos.removeWhere((item) => item['id'] == id);
              _videos.removeWhere((item) => item['id'] == id);
              _documents.removeWhere((item) => item['id'] == id);
              _links.removeWhere((item) => item['id'] == id);
              setState(() {});
              Navigator.pop(context);
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Media, Files & Links'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _loadMedia,
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text('Select Multiple'),
                value: 'select',
              ),
              PopupMenuItem(
                child: Text('Save All'),
                value: 'save',
              ),
              PopupMenuItem(
                child: Text('Share'),
                value: 'share',
              ),
            ],
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Feature coming soon')),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
        children: [
          // Tabs
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                _buildTab('Photos', 0, _photos.length),
                _buildTab('Videos', 1, _videos.length),
                _buildTab('Docs', 2, _documents.length),
                _buildTab('Links', 3, _links.length),
              ],
            ),
          ),

          // Stats
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.blue[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  icon: Icons.photo,
                  value: '${_photos.length}',
                  label: 'Photos',
                ),
                _buildStatItem(
                  icon: Icons.video_library,
                  value: '${_videos.length}',
                  label: 'Videos',
                ),
                _buildStatItem(
                  icon: Icons.description,
                  value: '${_documents.length}',
                  label: 'Docs',
                ),
                _buildStatItem(
                  icon: Icons.link,
          // Media Grid/List
          Expanded(
            child: _currentList.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _selectedTab == 0
                        ? Icons.photo_library
                        : _selectedTab == 1
                        ? Icons.video_library
                        : _selectedTab == 2
                        ? Icons.description
                        : Icons.link,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: 20),
                  Text(
                    _emptyMessage,
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Media shared in this chat will appear here',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : RefreshIndicator(
                    onRefresh: _loadMedia,
                    child: _selectedTab < 2 // Photos and Videos use grid
                        ? GridView.builder(
                            padding: EdgeInsets.all(8),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 4,
                              mainAxisSpacing: 4,
                            ),
                            itemCount: _currentList.length,
                            itemBuilder: (context, index) {
                              return _buildMediaGridItem(_currentList[index]);
                            },
                          )
                        : ListView.builder(
                            padding: EdgeInsets.all(16),
                            itemCount: _currentList.length,
                            itemBuilder: (context, index) {
                              return _buildMediaListItem(_currentList[index]);
                            },
                          ),
                  ),
          ),    : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _currentList.length,
              itemBuilder: (context, index) {
                return _buildMediaListItem(_currentList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index, int count) {
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: _selectedTab == index ? Colors.blue : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: _selectedTab == index ? FontWeight.bold : FontWeight.normal,
                  color: _selectedTab == index ? Colors.blue : Colors.grey[600],
                ),
              ),
              SizedBox(height: 4),
              Text(
                '$count',
                style: TextStyle(
                  fontSize: 12,
                  color: _selectedTab == index ? Colors.blue : Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem({required IconData icon, required String value, required String label}) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.blue),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildMediaGridItem(Map<String, dynamic> media) {
    return GestureDetector(
      onTap: () {
        _showMediaPreview(media);
      },
      onLongPress: () {
        _showMediaOptions(media);
      },
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Icon(
                media['type'] == 'image' ? Icons.photo : Icons.video_library,
                size: 40,
                color: Colors.grey[400],
              ),
            ),
          ),
          if (media['type'] == 'video')
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  media['duration'],
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ),
          Positioned(
            bottom: 4,
            left: 4,
            right: 4,
            child: Text(
              media['date'],
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                shadows: [
                  Shadow(
                    color: Colors.black,
                    blurRadius: 2,
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaListItem(Map<String, dynamic> media) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Icon(
              media['type'] == 'document' ? Icons.description : Icons.link,
              color: Colors.blue,
            ),
          ),
        ),
        title: Text(
          media['type'] == 'document' ? media['name'] : media['title'],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              media['type'] == 'document' ? media['size'] : media['url'],
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text(
                  media['sender'],
                  style: TextStyle(fontSize: 12, color: Colors.blue),
                ),
                SizedBox(width: 8),
                Text(
                  '• ${media['date']}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              child: Text('Download'),
              value: 'download',
            ),
            PopupMenuItem(
              child: Text('Share'),
              value: 'share',
            ),
            PopupMenuItem(
              child: Text('Delete', style: TextStyle(color: Colors.red)),
              value: 'delete',
            ),
          ],
          onSelected: (value) {
            if (value == 'download') {
              _downloadMedia(media);
            } else if (value == 'delete') {
              _deleteMedia(media['id']);
            }
          },
        ),
        onTap: () {
          if (media['type'] == 'link') {
            // Open link
          } else {
            // Open document
          }
        },
      ),
    );
  }

  void _showMediaPreview(Map<String, dynamic> media) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: Container(
          width: double.maxFinite,
          height: 400,
          color: Colors.black87,
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Icon(
                    media['type'] == 'image' ? Icons.photo : Icons.video_library,
                    size: 100,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                color: Colors.black54,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Shared by ${media['sender']}',
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          media['date'],
                          style: TextStyle(color: Colors.grey[300], fontSize: 12),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.download, color: Colors.white),
                          onPressed: () => _downloadMedia(media),
                        ),
                        IconButton(
                          icon: Icon(Icons.share, color: Colors.white),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMediaOptions(Map<String, dynamic> media) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.download),
            title: Text('Download'),
            onTap: () {
              Navigator.pop(context);
              _downloadMedia(media);
            },
          ),
          ListTile(
            leading: Icon(Icons.share),
            title: Text('Share'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.delete, color: Colors.red),
            title: Text('Delete', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              _deleteMedia(media['id']);
            },
          ),
        ],
      ),
    );
  }
}