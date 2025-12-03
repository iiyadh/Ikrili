import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.blue.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 35, color: Colors.blue),
                ),
                SizedBox(height: 10),
                Text(
                  'Property App',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'user@example.com',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Core Section
          _buildSectionHeader('Main'),
          _buildDrawerItem(
            context,
            icon: Icons.home,
            title: 'Home',
            route: '/home',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.favorite,
            title: 'Favorites',
            route: '/favorites',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.settings,
            title: 'Settings',
            route: '/settings',
          ),
          Divider(),

          // Property Section
          _buildSectionHeader('Properties'),
          _buildDrawerItem(
            context,
            icon: Icons.list,
            title: 'Property List',
            route: '/property-list',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.add_business,
            title: 'Add Property',
            route: '/add-property',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.map,
            title: 'Map View',
            route: '/property-map',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.filter_list,
            title: 'Search & Filter',
            route: '/search-filter',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.bookmark,
            title: 'Saved Properties',
            route: '/saved-properties',
          ),
          Divider(),

          // Booking Section
          _buildSectionHeader('Bookings'),
          _buildDrawerItem(
            context,
            icon: Icons.history,
            title: 'Booking History',
            route: '/booking-history',
          ),
          Divider(),

          // Chat Section
          _buildSectionHeader('Messages'),
          _buildDrawerItem(
            context,
            icon: Icons.chat,
            title: 'Chats',
            route: '/chat-list',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.contacts,
            title: 'Contacts',
            route: '/chat-contacts',
          ),
          Divider(),

          // Profile Section
          _buildSectionHeader('Profile'),
          _buildDrawerItem(
            context,
            icon: Icons.person,
            title: 'My Profile',
            route: '/profile',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.business,
            title: 'My Properties',
            route: '/my-properties',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.notifications,
            title: 'Notifications',
            route: '/notifications',
          ),
          Divider(),

          // Help Section
          _buildSectionHeader('Help & Info'),
          _buildDrawerItem(
            context,
            icon: Icons.help,
            title: 'Help & Support',
            route: '/help-support',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.info,
            title: 'About',
            route: '/about',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.description,
            title: 'Terms & Conditions',
            route: '/terms-conditions',
          ),
          Divider(),

          // Auth Section
          _buildSectionHeader('Account'),
          _buildDrawerItem(
            context,
            icon: Icons.login,
            title: 'Login',
            route: '/login',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.app_registration,
            title: 'Register',
            route: '/register',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.logout,
            title: 'Logout',
            onTap: () {
              Navigator.pop(context);
              _showLogoutDialog(context);
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey[600],
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? route,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(
        title,
        style: TextStyle(fontSize: 16),
      ),
      onTap: onTap ??
          () {
            Navigator.pop(context); // Close drawer
            if (route != null) {
              Navigator.pushNamed(context, route);
            }
          },
      trailing: Icon(Icons.chevron_right, color: Colors.grey[400], size: 20),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Logout'),
          content: Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/welcome');
              },
              child: Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
            ),
          ],
        );
      },
    );
  }
}
