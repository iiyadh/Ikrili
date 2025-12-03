import 'package:flutter/material.dart';

class SavedPropertiesScreen extends StatefulWidget {
  @override
  _SavedPropertiesScreenState createState() => _SavedPropertiesScreenState();
}

class _SavedPropertiesScreenState extends State<SavedPropertiesScreen> {
  List<Map<String, dynamic>> _savedProperties = [
    {
      'id': 1,
      'title': 'Luxury Penthouse with View',
      'price': 4500,
      'location': 'Manhattan, NY',
      'type': 'Penthouse',
      'bedrooms': 3,
      'bathrooms': 3,
      'area': 2200,
      'image': '🏙️',
      'savedDate': '2024-01-15',
      'contacted': true,
      'notes': 'Great view, but expensive',
    },
    {
      'id': 2,
      'title': 'Modern Studio Apartment',
      'price': 1200,
      'location': 'Brooklyn, NY',
      'type': 'Studio',
      'bedrooms': 1,
      'bathrooms': 1,
      'area': 650,
      'image': '🏢',
      'savedDate': '2024-01-12',
      'contacted': false,
      'notes': '',
    },
    {
      'id': 3,
      'title': 'Family House with Garden',
      'price': 3200,
      'location': 'Queens, NY',
      'type': 'House',
      'bedrooms': 4,
      'bathrooms': 3,
      'area': 1800,
      'image': '🏡',
      'savedDate': '2024-01-10',
      'contacted': true,
      'notes': 'Perfect for family, schedule visit',
    },
  ];

  List<Map<String, dynamic>> _folders = [
    {
      'name': 'Favorites',
      'count': 3,
      'color': Colors.red[400],
    },
    {
      'name': 'To Visit',
      'count': 2,
      'color': Colors.blue[400],
    },
    {
      'name': 'Budget Options',
      'count': 1,
      'color': Colors.green[400],
    },
    {
      'name': 'Luxury',
      'count': 1,
      'color': Colors.purple[400],
    },
  ];

  bool _isGridView = false;
  int _selectedFolder = 0;

  void _removeProperty(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Remove Property'),
        content: Text('Remove this property from your saved list?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _savedProperties.removeWhere((item) => item['id'] == id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Property removed')),
              );
            },
            child: Text('Remove', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showNotesDialog(int index) {
    final property = _savedProperties[index];
    final notesController = TextEditingController(text: property['notes']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Notes'),
        content: TextField(
          controller: notesController,
          decoration: InputDecoration(
            hintText: 'Add your notes about this property...',
            border: OutlineInputBorder(),
          ),
          maxLines: 4,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _savedProperties[index]['notes'] = notesController.text;
              });
              Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  void _createNewFolder() {
    final folderNameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Create New Folder'),
        content: TextField(
          controller: folderNameController,
          decoration: InputDecoration(
            hintText: 'Folder name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (folderNameController.text.isNotEmpty) {
                setState(() {
                  _folders.add({
                    'name': folderNameController.text,
                    'count': 0,
                    'color': Colors.primaries[_folders.length % Colors.primaries.length],
                  });
                });
                Navigator.pop(context);
              }
            },
            child: Text('Create'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Saved Properties'),
        actions: [
          IconButton(
            icon: Icon(_isGridView ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() => _isGridView = !_isGridView);
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text('Export List'),
                value: 'export',
              ),
              PopupMenuItem(
                child: Text('Sort by Date'),
                value: 'sort_date',
              ),
              PopupMenuItem(
                child: Text('Sort by Price'),
                value: 'sort_price',
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Folders Section
          Container(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              children: [
                _buildAddFolderButton(),
                SizedBox(width: 12),
                ..._folders.asMap().entries.map((entry) {
                  final index = entry.key;
                  final folder = entry.value;
                  return _buildFolderCard(folder, index);
                }),
              ],
            ),
          ),

          // Properties Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_savedProperties.length} properties saved',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    // Show filtering options
                  },
                  child: Text('Filter'),
                ),
              ],
            ),
          ),

          // Properties List/Grid
          Expanded(
            child: _savedProperties.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 20),
                  Text(
                    'No saved properties yet',
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Tap the bookmark icon on any property to save it here',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : _isGridView
                ? GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: _savedProperties.length,
              itemBuilder: (context, index) {
                return _buildPropertyGridItem(_savedProperties[index]);
              },
            )
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _savedProperties.length,
              itemBuilder: (context, index) {
                return _buildPropertyListItem(_savedProperties[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddFolderButton() {
    return GestureDetector(
      onTap: _createNewFolder,
      child: Container(
        width: 80,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!, width: 2, style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 30, color: Colors.grey[600]),
            SizedBox(height: 8),
            Text(
              'New',
              style: TextStyle(color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFolderCard(Map<String, dynamic> folder, int index) {
    return GestureDetector(
      onTap: () {
        setState(() => _selectedFolder = index);
      },
      child: Container(
        width: 80,
        decoration: BoxDecoration(
          color: _selectedFolder == index ? folder['color'] : folder['color']!.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _selectedFolder == index ? folder['color']! : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.folder,
              size: 30,
              color: _selectedFolder == index ? Colors.white : folder['color'],
            ),
            SizedBox(height: 8),
            Text(
              folder['name'],
              style: TextStyle(
                color: _selectedFolder == index ? Colors.white : Colors.grey[800],
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
            SizedBox(height: 4),
            Text(
              '${folder['count']}',
              style: TextStyle(
                color: _selectedFolder == index ? Colors.white : Colors.grey[600],
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyListItem(Map<String, dynamic> property, int index) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          // Property Image and Status
          Stack(
            children: [
              Container(
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Center(
                  child: Text(
                    property['image'],
                    style: TextStyle(fontSize: 60),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: property['contacted'] ? Colors.green : Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    property['contacted'] ? 'Contacted' : 'Not Contacted',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),

          // Property Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        property['title'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.more_vert),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: Icon(Icons.note_add),
                                title: Text('Add Notes'),
                                onTap: () {
                                  Navigator.pop(context);
                                  _showNotesDialog(index);
                                },
                              ),
                              ListTile(
                                leading: Icon(Icons.share),
                                title: Text('Share'),
                                onTap: () {},
                              ),
                              ListTile(
                                leading: Icon(Icons.remove_circle, color: Colors.red),
                                title: Text('Remove', style: TextStyle(color: Colors.red)),
                                onTap: () {
                                  Navigator.pop(context);
                                  _removeProperty(property['id']);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),

                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey),
                    SizedBox(width: 4),
                    Text(
                      property['location'],
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),

                SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildPropertyFeature(Icons.hotel, '${property['bedrooms']} Beds'),
                    _buildPropertyFeature(Icons.bathtub, '${property['bathrooms']} Baths'),
                    _buildPropertyFeature(Icons.crop_square, '${property['area']} sqft'),
                  ],
                ),

                SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(
                      label: Text(property['type']),
                      backgroundColor: Colors.blue[50],
                    ),
                    Text(
                      '\$${property['price']}/month',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12),

                if (property['notes'].isNotEmpty)
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.note, size: 16, color: Colors.grey[600]),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            property['notes'],
                            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                          ),
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Text('Contact Agent'),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('Schedule Visit'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertyGridItem(Map<String, dynamic> property) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Center(
                child: Text(
                  property['image'],
                  style: TextStyle(fontSize: 40),
                ),
              ),
            ),

            // Details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property['title'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Text(
                    property['location'],
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.hotel, size: 12, color: Colors.grey),
                      Text(' ${property['bedrooms']}'),
                      SizedBox(width: 8),
                      Icon(Icons.bathtub, size: 12, color: Colors.grey),
                      Text(' ${property['bathrooms']}'),
                      Spacer(),
                      Text(
                        '\$${property['price']}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: property['contacted'] ? Colors.green[50] : Colors.orange[50],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      property['contacted'] ? 'Contacted' : 'Not Contacted',
                      style: TextStyle(
                        fontSize: 10,
                        color: property['contacted'] ? Colors.green[700] : Colors.orange[700],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyFeature(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
      ],
    );
  }
}