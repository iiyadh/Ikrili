import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  final String _appVersion = '2.0.1';
  final String _buildNumber = '20240115';

  Future<void> _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // App Logo and Info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.home_work,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Property App',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Find your perfect home',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Version $_appVersion (Build $_buildNumber)',
                      style: TextStyle(color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            // Description
            Text(
              'Property App helps you find, list, and manage properties with ease. '
                  'Connect with property owners, schedule visits, and make informed decisions.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 30),

            // Team Section
            Text(
              'Our Team',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildTeamMember('John', 'CEO'),
                _buildTeamMember('Sarah', 'CTO'),
                _buildTeamMember('Mike', 'Designer'),
              ],
            ),
            SizedBox(height: 30),

            // Features
            Text(
              'Key Features',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              childAspectRatio: 1.5,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildFeatureCard(Icons.search, 'Smart Search'),
                _buildFeatureCard(Icons.verified, 'Verified Listings'),
                _buildFeatureCard(Icons.chat, 'Instant Chat'),
                _buildFeatureCard(Icons.calendar_today, 'Booking System'),
                _buildFeatureCard(Icons.security, 'Secure Payments'),
                _buildFeatureCard(Icons.support_agent, '24/7 Support'),
              ],
            ),
            SizedBox(height: 30),

            // Statistics
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem('10K+', 'Properties'),
                    _buildStatItem('5K+', 'Users'),
                    _buildStatItem('50+', 'Cities'),
                    _buildStatItem('99%', 'Satisfaction'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            // Social Links
            Text(
              'Connect With Us',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.facebook, color: Colors.blue[800]),
                  onPressed: () => _launchURL('https://facebook.com'),
                ),
                IconButton(
                  icon: Icon(Icons.tiktok),
                  onPressed: () => _launchURL('https://tiktok.com'),
                ),
                IconButton(
                  icon: Icon(Icons.camera),
                  onPressed: () => _launchURL('https://instagram.com'),
                ),
                IconButton(
                  icon: Icon(Icons.telegram),
                  onPressed: () => _launchURL('https://twitter.com'),
                ),
              ],
            ),
            SizedBox(height: 30),

            // Legal Links
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.description),
                    title: Text('Terms of Service'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () => _launchURL('https://example.com/terms'),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.security),
                    title: Text('Privacy Policy'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () => _launchURL('https://example.com/privacy'),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.gavel),
                    title: Text('Legal Information'),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () => _launchURL('https://example.com/legal'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Copyright
            Text(
              '© 2024 Property App. All rights reserved.',
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamMember(String name, String role) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          child: Text(
            name[0],
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 8),
        Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        Text(role, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildFeatureCard(IconData icon, String title) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: Colors.blue),
            SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    );
  }
}