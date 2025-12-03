import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'auth/terms_conditions_screen.dart';
import 'profile/help_support_screen.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _locationEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      drawer: AppDrawer(),
      body: ListView(
        children: [
          // Notifications
          _buildSettingsSection(
            title: 'Notifications',
            children: [
              SwitchListTile(
                title: Text('Push Notifications'),
                subtitle: Text('Receive property updates'),
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() => _notificationsEnabled = value);
                },
              ),
              ListTile(
                title: Text('Notification Sounds'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Notification settings coming soon')),
                  );
                },
              ),
            ],
          ),

          // Appearance
          _buildSettingsSection(
            title: 'Appearance',
            children: [
              SwitchListTile(
                title: Text('Dark Mode'),
                subtitle: Text('Switch to dark theme'),
                value: _darkModeEnabled,
                onChanged: (value) {
                  setState(() => _darkModeEnabled = value);
                },
              ),
            ],
          ),

          // Privacy
          _buildSettingsSection(
            title: 'Privacy',
            children: [
              SwitchListTile(
                title: Text('Location Services'),
                subtitle: Text('Show properties near you'),
                value: _locationEnabled,
                onChanged: (value) {
                  setState(() => _locationEnabled = value);
                },
              ),
              ListTile(
                title: Text('Privacy Policy'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Privacy Policy coming soon')),
                  );
                },
              ),
              ListTile(
                title: Text('Terms of Service'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TermsConditionsScreen(),
                    ),
                  );
                },
              ),
            ],
          ),

          // Support
          _buildSettingsSection(
            title: 'Support',
            children: [
              ListTile(
                leading: Icon(Icons.help),
                title: Text('Help Center'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HelpSupportScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.mail),
                title: Text('Contact Us'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Email: support@propertyapp.com')),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.star),
                title: Text('Rate App'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Thanks for your feedback!')),
                  );
                },
              ),
            ],
          ),

          // App Info
          _buildSettingsSection(
            title: 'About',
            children: [
              ListTile(
                title: Text('App Version'),
                subtitle: Text('1.0.0'),
              ),
              ListTile(
                title: Text('Build Number'),
                subtitle: Text('1001'),
              ),
            ],
          ),

          // Clear Cache
          Padding(
            padding: const EdgeInsets.all(20),
            child: OutlinedButton(
              onPressed: () {
                _showClearCacheDialog(context);
              },
              child: Text('Clear Cache'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
        ),
        Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  void _showClearCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear Cache'),
        content: Text('This will remove all temporary data. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Cache cleared successfully'),
                ),
              );
            },
            child: Text('Clear'),
          ),
        ],
      ),
    );
  }
}