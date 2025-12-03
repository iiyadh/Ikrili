import 'package:flutter/material.dart';

class HelpSupportScreen extends StatefulWidget {
  @override
  _HelpSupportScreenState createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final List<Map<String, dynamic>> _faqs = [
    {
      'question': 'How do I list a property?',
      'answer': 'To list a property, go to the "My Properties" section and tap the "+" button. '
          'Follow the step-by-step process to add all necessary details and photos.',
      'expanded': false,
    },
    {
      'question': 'How do I contact a property owner?',
      'answer': 'You can contact a property owner by tapping the "Contact" button on the property '
          'details page. This will allow you to send a message directly to the owner.',
      'expanded': false,
    },
    {
      'question': 'What payment methods are accepted?',
      'answer': 'We accept all major credit cards (Visa, MasterCard, American Express), PayPal, '
          'Google Pay, and Apple Pay. All payments are secured with 256-bit SSL encryption.',
      'expanded': false,
    },
    {
      'question': 'How do I cancel a booking?',
      'answer': 'Go to "My Bookings" section, select the booking you want to cancel, and tap '
          '"Cancel Booking". Please note cancellation policies may apply.',
      'expanded': false,
    },
    {
      'question': 'Is my personal information secure?',
      'answer': 'Yes, we use industry-standard encryption and security measures to protect your '
          'personal information. We never share your data with third parties without consent.',
      'expanded': false,
    },
  ];

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  List<Map<String, dynamic>> get _filteredFaqs {
    if (_searchController.text.isEmpty) {
      return _faqs;
    }
    final query = _searchController.text.toLowerCase();
    return _faqs.where((faq) {
      return faq['question'].toLowerCase().contains(query) ||
          faq['answer'].toLowerCase().contains(query);
    }).toList();
  }

  void _toggleFaq(int index) {
    setState(() {
      _faqs[index]['expanded'] = !_faqs[index]['expanded'];
    });
  }

  void _submitSupportRequest() {
    if (_subjectController.text.isEmpty || _messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Simulate API call
    Future.delayed(Duration(seconds: 2), () {
      setState(() => _isLoading = false);
      _subjectController.clear();
      _messageController.clear();
      _emailController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Support request sent successfully'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  void _callSupport() {
    // Open phone dialer
  }

  void _openLiveChat() {
    // Open live chat
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Help & Support'),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.question_answer), text: 'FAQs'),
              Tab(icon: Icon(Icons.email), text: 'Contact'),
              Tab(icon: Icon(Icons.info), text: 'Resources'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // FAQ Tab
            SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search Bar
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search FAQs...',
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.search),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                            icon: Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                              : null,
                        ),
                        onChanged: (value) => setState(() {}),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // FAQs List
                  if (_filteredFaqs.isEmpty)
                    Center(
                      child: Column(
                        children: [
                          Icon(Icons.search_off, size: 60, color: Colors.grey[400]),
                          SizedBox(height: 20),
                          Text(
                            'No FAQs found',
                            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Try a different search term',
                            style: TextStyle(color: Colors.grey[500]),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: _filteredFaqs.asMap().entries.map((entry) {
                        final index = entry.key;
                        final faq = entry.value;
                        return _buildFaqCard(faq, index);
                      }).toList(),
                    ),
                ],
              ),
            ),

            // Contact Tab
            SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Actions
                  Text(
                    'Quick Contact',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          child: InkWell(
                            onTap: _callSupport,
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                children: [
                                  Icon(Icons.phone, size: 40, color: Colors.blue),
                                  SizedBox(height: 12),
                                  Text(
                                    'Call Us',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '+1 (800) 123-4567',
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Card(
                          child: InkWell(
                            onTap: _openLiveChat,
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                children: [
                                  Icon(Icons.chat, size: 40, color: Colors.green),
                                  SizedBox(height: 12),
                                  Text(
                                    'Live Chat',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '24/7 Available',
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),

                  // Contact Form
                  Text(
                    'Send us a Message',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              labelText: 'Your Email',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.email),
                            ),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 16),
                          TextFormField(
                            controller: _subjectController,
                            decoration: InputDecoration(
                              labelText: 'Subject*',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.subject),
                            ),
                          ),
                          SizedBox(height: 16),
                          TextFormField(
                            controller: _messageController,
                            decoration: InputDecoration(
                              labelText: 'Message*',
                              border: OutlineInputBorder(),
                              alignLabelWithHint: true,
                            ),
                            maxLines: 5,
                          ),
                          SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _submitSupportRequest,
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 16),
                              ),
                              child: _isLoading
                                  ? CircularProgressIndicator(color: Colors.white)
                                  : Text('Send Message'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Contact Info
                  SizedBox(height: 30),
                  Text(
                    'Contact Information',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          _buildContactInfo(
                            icon: Icons.email,
                            title: 'Email',
                            value: 'support@propertyapp.com',
                          ),
                          Divider(),
                          _buildContactInfo(
                            icon: Icons.phone,
                            title: 'Phone',
                            value: '+1 (800) 123-4567',
                          ),
                          Divider(),
                          _buildContactInfo(
                            icon: Icons.location_on,
                            title: 'Address',
                            value: '123 Property Street, New York, NY 10001',
                          ),
                          Divider(),
                          _buildContactInfo(
                            icon: Icons.access_time,
                            title: 'Business Hours',
                            value: 'Monday - Friday: 9 AM - 6 PM\nSaturday: 10 AM - 4 PM\nSunday: Closed',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Resources Tab
            SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Helpful Resources',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),

                  // Resource Cards
                  _buildResourceCard(
                    icon: Icons.book,
                    title: 'User Guide',
                    description: 'Complete guide to using the app',
                    onTap: () {},
                  ),
                  SizedBox(height: 12),
                  _buildResourceCard(
                    icon: Icons.video_library,
                    title: 'Video Tutorials',
                    description: 'Learn how to use features',
                    onTap: () {},
                  ),
                  SizedBox(height: 12),
                  _buildResourceCard(
                    icon: Icons.description,
                    title: 'Terms & Conditions',
                    description: 'Read our terms of service',
                    onTap: () {},
                  ),
                  SizedBox(height: 12),
                  _buildResourceCard(
                    icon: Icons.security,
                    title: 'Privacy Policy',
                    description: 'How we protect your data',
                    onTap: () {},
                  ),
                  SizedBox(height: 12),
                  _buildResourceCard(
                    icon: Icons.bug_report,
                    title: 'Report a Bug',
                    description: 'Found an issue? Let us know',
                    onTap: () {},
                  ),
                  SizedBox(height: 12),
                  _buildResourceCard(
                    icon: Icons.rate_review,
                    title: 'Rate Our App',
                    description: 'Share your experience',
                    onTap: () {},
                  ),

                  // Community Section
                  SizedBox(height: 30),
                  Text(
                    'Community',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.forum, color: Colors.blue),
                            title: Text('Community Forum'),
                            subtitle: Text('Connect with other users'),
                            trailing: Icon(Icons.arrow_forward_ios),
                            onTap: () {},
                          ),
                          Divider(),
                          ListTile(
                            leading: Icon(Icons.groups, color: Colors.green),
                            title: Text('Facebook Group'),
                            subtitle: Text('Join our community'),
                            trailing: Icon(Icons.arrow_forward_ios),
                            onTap: () {},
                          ),
                        ],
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

  Widget _buildFaqCard(Map<String, dynamic> faq, int index) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(
          faq['question'],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
            child: Text(
              faq['answer'],
              style: TextStyle(color: Colors.grey[700]),
            ),
          ),
        ],
        initiallyExpanded: faq['expanded'],
        onExpansionChanged: (expanded) => _toggleFaq(index),
      ),
    );
  }

  Widget _buildContactInfo({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.blue),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(value),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResourceCard({
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.blue[50],
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.blue),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}