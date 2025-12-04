import 'package:flutter/material.dart';
import './payment_screen.dart';
import '../../services/booking_service.dart';
import '../../models/booking_model.dart';

class BookingDetailsScreen extends StatefulWidget {
  final int bookingId;
  final Map<String, dynamic> bookingData;
  final Map<String, dynamic> property;

  BookingDetailsScreen({
    required this.bookingId,
    required this.bookingData,
    required this.property,
  });

  @override
  _BookingDetailsScreenState createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  final BookingService _bookingService = BookingService();
  Booking? _booking;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBookingDetails();
  }

  Future<void> _loadBookingDetails() async {
    try {
      final booking = await _bookingService.getBookingById(widget.bookingId);
      setState(() {
        _booking = booking;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading booking: $e')),
      );
    }
  }

  final List<Map<String, dynamic>> _timeline = [
    {
      'title': 'Booking Requested',
      'description': 'You submitted the booking request',
      'time': 'Today, 10:30 AM',
      'completed': true,
    },
    {
      'title': 'Under Review',
      'description': 'Property owner is reviewing your request',
      'time': 'Today, 10:35 AM',
      'completed': true,
    },
    {
      'title': 'Booking Confirmed',
      'description': 'Property owner confirmed your booking',
      'time': 'Tomorrow',
      'completed': false,
    },
    {
      'title': 'Visit Property',
      'description': 'Scheduled property visit',
      'time': 'Feb 15, 2:00 PM',
      'completed': false,
    },
  ];

  final List<Map<String, dynamic>> _documents = [
    {
      'name': 'Terms & Conditions',
      'type': 'PDF',
      'size': '256 KB',
      'icon': Icons.description,
    },
    {
      'name': 'Property Details',
      'type': 'PDF',
      'size': '512 KB',
      'icon': Icons.home,
    },
  ];

  Future<void> _cancelBooking() async {
    final reasonController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cancel Booking'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Are you sure you want to cancel this booking?'),
            SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: InputDecoration(
                labelText: 'Cancellation Reason',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Yes', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        final result = await _bookingService.cancelBooking(
          widget.bookingId,
          reasonController.text.isEmpty ? 'No reason provided' : reasonController.text,
        );
        if (result['success']) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Booking cancelled successfully')),
          );
          Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(result['message'] ?? 'Failed to cancel booking')),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _rescheduleBooking() {
    // Open date/time picker for rescheduling
  }

  void _makePayment() {
    final amount = _booking?.amount ?? 100.00;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(
          amount: amount,
          bookingId: widget.bookingId,
          userId: _booking?.userId ?? 1,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text('Booking Details')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_booking == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Booking Details')),
        body: Center(child: Text('Booking not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Booking Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () {
              // Share booking details
            },
          ),
          IconButton(
            icon: Icon(Icons.print),
            onPressed: () {
              // Print booking details
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Booking Status Card
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Booking ID',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        Text(
                          widget.bookingId as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Booking Confirmed',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                                Text(
                                  'Your booking has been confirmed by the property owner',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.green[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Property Details
            Text(
              'Property Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          widget.property['image'] ?? '🏠',
                          style: TextStyle(fontSize: 40),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.property['title'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            widget.property['location'],
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.phone, size: 16, color: Colors.grey),
                              SizedBox(width: 4),
                              Text('+1 (555) 123-4567'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Booking Information
            Text(
              'Booking Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildInfoRow('Date', widget.bookingData['date']?.toString() ?? 'N/A'),
                    Divider(),
                    _buildInfoRow('Time', widget.bookingData['time']?.toString() ?? 'N/A'),
                    Divider(),
                    _buildInfoRow('Purpose', widget.bookingData['purpose'] ?? 'N/A'),
                    Divider(),
                    _buildInfoRow('Guests', '${widget.bookingData['guests']} person(s)'),
                    Divider(),
                    _buildInfoRow('Booking Type', 'Standard'),
                    Divider(),
                    _buildInfoRow('Duration', '1 hour'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Payment Information
            Text(
              'Payment Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildPaymentRow('Booking Fee', '\$50.00'),
                    Divider(),
                    _buildPaymentRow('Security Deposit', '\$200.00'),
                    Divider(),
                    _buildPaymentRow('Tax (10%)', '\$25.00'),
                    Divider(),
                    _buildPaymentRow(
                      'Total Amount',
                      '\$275.00',
                      isTotal: true,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Booking Timeline
            Text(
              'Booking Timeline',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: _timeline.asMap().entries.map((entry) {
                    final index = entry.key;
                    final step = entry.value;
                    return _buildTimelineStep(step, index);
                  }).toList(),
                ),
              ),
            ),
            SizedBox(height: 20),

            // Documents
            Text(
              'Documents',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: _documents.map((doc) {
                    return ListTile(
                      leading: Icon(doc['icon'], color: Colors.blue),
                      title: Text(doc['name']),
                      subtitle: Text('${doc['type']} • ${doc['size']}'),
                      trailing: IconButton(
                        icon: Icon(Icons.download),
                        onPressed: () {},
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            SizedBox(height: 30),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _cancelBooking,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: Colors.red),
                    ),
                    child: Text(
                      'Cancel Booking',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _rescheduleBooking,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Reschedule'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _makePayment,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text('Make Payment'),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.grey[600]),
        ),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildPaymentRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: isTotal ? 16 : 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: isTotal ? 18 : 14,
            color: isTotal ? Colors.blue : Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineStep(Map<String, dynamic> step, int index) {
    return Container(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline dot
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: step['completed'] ? Colors.green : Colors.grey[300],
              border: Border.all(
                color: Colors.grey,
                width: 2,
              ),
            ),
            child: step['completed']
                ? Icon(Icons.check, size: 16, color: Colors.white)
                : null,
          ),
          SizedBox(width: 12),

          // Timeline content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step['title'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: step['completed'] ? Colors.green : Colors.grey[700],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  step['description'],
                  style: TextStyle(color: Colors.grey[600]),
                ),
                SizedBox(height: 4),
                Text(
                  step['time'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color statusColor;
    IconData statusIcon;
    String statusText;
    String statusDescription;

    switch (status.toLowerCase()) {
      case 'confirmed':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        statusText = 'Booking Confirmed';
        statusDescription = 'Your booking has been confirmed by the property owner';
        break;
      case 'pending':
        statusColor = Colors.orange;
        statusIcon = Icons.schedule;
        statusText = 'Booking Pending';
        statusDescription = 'Waiting for property owner confirmation';
        break;
      case 'cancelled':
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        statusText = 'Booking Cancelled';
        statusDescription = 'This booking has been cancelled';
        break;
      case 'completed':
        statusColor = Colors.blue;
        statusIcon = Icons.check_circle_outline;
        statusText = 'Booking Completed';
        statusDescription = 'This booking has been completed';
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.info;
        statusText = 'Unknown Status';
        statusDescription = 'Status information not available';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor),
      ),
      child: Row(
        children: [
          Icon(statusIcon, color: statusColor),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  statusText,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
                Text(
                  statusDescription,
                  style: TextStyle(
                    fontSize: 12,
                    color: statusColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}