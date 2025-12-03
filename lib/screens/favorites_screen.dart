import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'property/property_details_screen.dart';
import 'chat/chat_conversation_screen.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Map<String, dynamic>> _favorites = [
    {
      'id': 1,
      'title': 'Modern Apartment Downtown',
      'price': 1200,
      'location': 'New York, NY',
      'type': 'Apartment',
      'image': '🏢',
    },
    {
      'id': 3,
      'title': 'Cozy Studio near University',
      'price': 800,
      'location': 'Boston, MA',
      'type': 'Studio',
      'image': '🏠',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorites'),
      ),
      body: _favorites.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 80,
              color: Colors.grey[400],
            ),
            SizedBox(height: 20),
            Text(
              'No favorites yet',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Tap the heart icon on any property to add it here',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _favorites.length,
        itemBuilder: (context, index) {
          final property = _favorites[index];
          return _buildFavoriteCard(property);
        },
      ),
    );
  }

  Widget _buildFavoriteCard(Map<String, dynamic> property) {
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
                  'isFavorite': true,
                },
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
            // Property Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  property['image'],
                  style: TextStyle(fontSize: 40),
                ),
              ),
            ),
            SizedBox(width: 16),

            // Property Details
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
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 14, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(
                        property['location'],
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Chip(
                    label: Text(property['type']),
                    backgroundColor: Colors.blue[50],
                    labelStyle: TextStyle(fontSize: 12),
                  ),
                  SizedBox(height: 5),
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

              // Action Buttons
              Column(
                children: [
                  IconButton(
                    icon: Icon(Icons.favorite, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _favorites.removeWhere((item) => item['id'] == property['id']);
                      });
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.message),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatConversationScreen(
                            userName: 'Property Owner',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}