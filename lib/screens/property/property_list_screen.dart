import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';
import 'property_details_screen.dart';
import 'add_property_screen.dart';
import 'search_filter_screen.dart';

class PropertyListScreen extends StatefulWidget {
  @override
  _PropertyListScreenState createState() => _PropertyListScreenState();
}

class _PropertyListScreenState extends State<PropertyListScreen> {
  List<Map<String, dynamic>> _properties = [
    {
      'id': 1,
      'title': 'Modern Apartment Downtown',
      'price': 1200,
      'location': 'New York, NY',
      'type': 'Apartment',
      'bedrooms': 2,
      'bathrooms': 2,
      'area': 1200,
      'image': '🏢',
      'isFavorite': true,
    },
    {
      'id': 2,
      'title': 'Luxury Villa with Pool',
      'price': 3500,
      'location': 'Miami, FL',
      'type': 'Villa',
      'bedrooms': 4,
      'bathrooms': 3,
      'area': 2800,
      'image': '🏡',
      'isFavorite': false,
    },
    {
      'id': 3,
      'title': 'Cozy Studio near University',
      'price': 800,
      'location': 'Boston, MA',
      'type': 'Studio',
      'bedrooms': 1,
      'bathrooms': 1,
      'area': 600,
      'image': '🏠',
      'isFavorite': true,
    },
    {
      'id': 4,
      'title': 'Commercial Office Space',
      'price': 5000,
      'location': 'Chicago, IL',
      'type': 'Commercial',
      'bedrooms': 0,
      'bathrooms': 2,
      'area': 5000,
      'image': '🏢',
      'isFavorite': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Properties'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchFilterScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.map),
            onPressed: () {
              // Map view can be implemented later
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Map view coming soon!')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _properties.length,
        itemBuilder: (context, index) {
          final property = _properties[index];
          return _buildPropertyCard(property);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPropertyScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Widget _buildPropertyCard(Map<String, dynamic> property) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PropertyDetailsScreen(property: property),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Property Image
            Container(
              height: 200,
              color: Colors.blue[50],
              child: Center(
                child: Text(
                  property['image'],
                  style: TextStyle(fontSize: 80),
                ),
              ),
            ),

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
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          property['isFavorite']
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: property['isFavorite']
                              ? Colors.red
                              : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            property['isFavorite'] = !property['isFavorite'];
                          });
                        },
                      ),
                    ],
                  ),

                  SizedBox(height: 8),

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
                      _buildPropertyFeature(
                        icon: Icons.hotel,
                        text: '${property['bedrooms']} Bed',
                      ),
                      _buildPropertyFeature(
                        icon: Icons.bathtub,
                        text: '${property['bathrooms']} Bath',
                      ),
                      _buildPropertyFeature(
                        icon: Icons.crop_square,
                        text: '${property['area']} sqft',
                      ),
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyFeature({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        SizedBox(width: 4),
        Text(text, style: TextStyle(color: Colors.grey[700])),
      ],
    );
  }
}