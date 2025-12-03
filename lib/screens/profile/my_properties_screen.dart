import 'package:flutter/material.dart';
import '../property/edit_property_screen.dart';
import '../property/property_details_screen.dart';

class MyPropertiesScreen extends StatefulWidget {
  @override
  _MyPropertiesScreenState createState() => _MyPropertiesScreenState();
}

class _MyPropertiesScreenState extends State<MyPropertiesScreen> {
  int _selectedTab = 0; // 0: Listed, 1: Rented, 2: Drafts
  List<Map<String, dynamic>> _listedProperties = [
    {
      'id': 1,
      'title': 'Modern Apartment Downtown',
      'price': 1200,
      'status': 'active',
      'statusText': 'Active',
      'statusColor': Colors.green,
      'views': 245,
      'inquiries': 12,
      'created': '2024-01-15',
      'type': 'Apartment',
      'image': '🏢',
    },
    {
      'id': 2,
      'title': 'Luxury Villa with Pool',
      'price': 3500,
      'status': 'pending',
      'statusText': 'Pending Review',
      'statusColor': Colors.orange,
      'views': 120,
      'inquiries': 5,
      'created': '2024-01-20',
      'type': 'Villa',
      'image': '🏡',
    },
    {
      'id': 3,
      'title': 'Commercial Office Space',
      'price': 5000,
      'status': 'inactive',
      'statusText': 'Inactive',
      'statusColor': Colors.red,
      'views': 450,
      'inquiries': 18,
      'created': '2024-01-10',
      'type': 'Commercial',
      'image': '🏢',
    },
  ];

  List<Map<String, dynamic>> _rentedProperties = [
    {
      'id': 4,
      'title': 'Cozy Studio Apartment',
      'price': 800,
      'status': 'rented',
      'statusText': 'Rented',
      'statusColor': Colors.blue,
      'tenant': 'Sarah Johnson',
      'rentedSince': '2024-01-01',
      'type': 'Studio',
      'image': '🏠',
    },
  ];

  List<Map<String, dynamic>> _draftProperties = [
    {
      'id': 5,
      'title': 'Beachfront Property',
      'price': 2500,
      'status': 'draft',
      'statusText': 'Draft',
      'statusColor': Colors.grey,
      'lastEdited': '2024-01-18',
      'type': 'House',
      'image': '🏖️',
    },
  ];

  List<Map<String, dynamic>> get _currentList {
    switch (_selectedTab) {
      case 0: return _listedProperties;
      case 1: return _rentedProperties;
      case 2: return _draftProperties;
      default: return _listedProperties;
    }
  }

  String get _emptyMessage {
    switch (_selectedTab) {
      case 0: return 'You haven\'t listed any properties yet';
      case 1: return 'No rented properties';
      case 2: return 'No draft properties';
      default: return 'No properties';
    }
  }

  void _changeStatus(int id, String newStatus) {
    setState(() {
      final property = _listedProperties.firstWhere((p) => p['id'] == id);
      property['status'] = newStatus;
      property['statusText'] = newStatus == 'active' ? 'Active' : 'Inactive';
      property['statusColor'] = newStatus == 'active' ? Colors.green : Colors.red;
    });
  }

  void _deleteProperty(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Property'),
        content: Text('Are you sure you want to delete this property?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _listedProperties.removeWhere((p) => p['id'] == id);
                _rentedProperties.removeWhere((p) => p['id'] == id);
                _draftProperties.removeWhere((p) => p['id'] == id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Property deleted')),
              );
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
        title: Text('My Properties'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              // Navigate to add property
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Tabs
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                _buildTab('Listed', 0, _listedProperties.length),
                _buildTab('Rented', 1, _rentedProperties.length),
                _buildTab('Drafts', 2, _draftProperties.length),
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
                  value: _listedProperties.length.toString(),
                  label: 'Listed',
                  color: Colors.blue,
                ),
                _buildStatItem(
                  value: _rentedProperties.length.toString(),
                  label: 'Rented',
                  color: Colors.green,
                ),
                _buildStatItem(
                  value: '12',
                  label: 'Inquiries',
                  color: Colors.orange,
                ),
                _buildStatItem(
                  value: '1,245',
                  label: 'Views',
                  color: Colors.purple,
                ),
              ],
            ),
          ),

          // Properties List
          Expanded(
            child: _currentList.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.home_work, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 20),
                  Text(
                    _emptyMessage,
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 10),
                  if (_selectedTab == 0 || _selectedTab == 2)
                    ElevatedButton(
                      onPressed: () {
                        // Navigate to add property
                      },
                      child: Text('List a Property'),
                    ),
                ],
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _currentList.length,
              itemBuilder: (context, index) {
                return _buildPropertyCard(_currentList[index]);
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _selectedTab == index ? Colors.blue : Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: _selectedTab == index ? Colors.white : Colors.grey[700],
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem({required String value, required String label, required Color color}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey[700]),
        ),
      ],
    );
  }

  Widget _buildPropertyCard(Map<String, dynamic> property) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PropertyDetailsScreen(
                property: {
                  ...property,
                  'bedrooms': 2,
                  'bathrooms': 1,
                  'area': 1000,
                  'location': 'City Center',
                  'isFavorite': false,
                },
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Property Header
              Row(
                children: [
                  // Image
                  Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      property['image'],
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                ),
                SizedBox(width: 12),

                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        property['title'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        '\$${property['price']}/month',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),

                // Status Badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: property['statusColor'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: property['statusColor']),
                  ),
                  child: Text(
                    property['statusText'],
                    style: TextStyle(
                      color: property['statusColor'],
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            // Property Stats (for listed properties)
            if (_selectedTab == 0)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildPropertyStat('Views', property['views'].toString()),
                  _buildPropertyStat('Inquiries', property['inquiries'].toString()),
                  _buildPropertyStat('Listed', property['created']),
                ],
              ),

            // Tenant Info (for rented properties)
            if (_selectedTab == 1 && property.containsKey('tenant'))
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      child: Icon(Icons.person, size: 20),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Rented to ${property['tenant']}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Since ${property['rentedSince']}',
                            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

            // Last Edited (for drafts)
            if (_selectedTab == 2)
              Text(
                'Last edited: ${property['lastEdited']}',
                style: TextStyle(color: Colors.grey[600]),
              ),

            SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                if (_selectedTab == 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        if (property['status'] == 'active') {
                          _changeStatus(property['id'], 'inactive');
                        } else {
                          _changeStatus(property['id'], 'active');
                        }
                      },
                      child: Text(
                        property['status'] == 'active' ? 'Deactivate' : 'Activate',
                      ),
                    ),
                  ),
                if (_selectedTab == 0) SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditPropertyScreen(
                            property: property,
                          ),
                        ),
                      );
                    },
                    child: Text('Edit'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _deleteProperty(property['id']),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.red),
                    ),
                    child: Text(
                      'Delete',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPropertyStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }
}