import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Terms & Conditions'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.gavel,
                  size: 40,
                  color: Colors.blue,
                ),
              ),
            ),
            SizedBox(height: 20),

            Text(
              'Terms and Conditions',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Last Updated: January 15, 2024',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 30),

            // Content
            _buildSection(
              title: '1. Acceptance of Terms',
              content:
              'By accessing and using Property App, you accept and agree to be bound '
                  'by the terms and provision of this agreement. If you do not agree to '
                  'abide by the above, please do not use this service.',
            ),

            _buildSection(
              title: '2. User Responsibilities',
              content:
              'You are responsible for maintaining the confidentiality of your account '
                  'and password. You agree to accept responsibility for all activities '
                  'that occur under your account.',
            ),

            _buildSection(
              title: '3. Property Listings',
              content:
              'All property listings must be accurate and truthful. We reserve the '
                  'right to remove any listing that violates our policies or contains '
                  'false information.',
            ),

            _buildSection(
              title: '4. Booking and Payments',
              content:
              'All bookings are subject to availability and confirmation. Payments '
                  'are processed through secure third-party providers. We are not '
                  'responsible for any issues with payment processing.',
            ),

            _buildSection(
              title: '5. Cancellation Policy',
              content:
              'Users may cancel bookings according to the specific property\'s '
                  'cancellation policy. Refunds are processed within 7-10 business days.',
            ),

            _buildSection(
              title: '6. Privacy Policy',
              content:
              'We respect your privacy and are committed to protecting your personal '
                  'information. Please refer to our Privacy Policy for details.',
            ),

            _buildSection(
              title: '7. Intellectual Property',
              content:
              'All content, features, and functionality of the app are owned by '
                  'Property App and are protected by international copyright, trademark, '
                  'and other intellectual property laws.',
            ),

            _buildSection(
              title: '8. Limitation of Liability',
              content:
              'Property App shall not be liable for any indirect, incidental, '
                  'special, consequential or punitive damages resulting from your use '
                  'of or inability to use the service.',
            ),

            _buildSection(
              title: '9. Changes to Terms',
              content:
              'We reserve the right to modify these terms at any time. We will '
                  'notify users of any changes by updating the date at the top of '
                  'this document.',
            ),

            _buildSection(
              title: '10. Governing Law',
              content:
              'These terms shall be governed by and construed in accordance with '
                  'the laws of the State of New York, without regard to its conflict '
                  'of law provisions.',
            ),

            SizedBox(height: 30),

            // Acceptance Checkbox
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'By using Property App, you acknowledge that you have read '
                            'and agree to these Terms and Conditions.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // Contact for Questions
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Questions?',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'If you have any questions about these Terms and Conditions, '
                          'please contact us at:',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'legal@propertyapp.com\n+1 (800) 123-4567',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Decline'),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, true);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Accept'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Container(
      margin: EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 16,
              height: 1.6,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}