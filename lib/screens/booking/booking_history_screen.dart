import 'package:flutter/material.dart';
import './booking_details_screen.dart';

class BookingHistoryScreen extends StatefulWidget {
  @override
  _BookingHistoryScreenState createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {
  int _selectedFilter = 0; // 0: All, 1: Upcoming, 2: Completed, 3: Cancelled
  List<Map<String, dynamic>> _bookings = [
    {
      'id': 'BK123456',
      'propertyTitle': 'Modern Apartment Downtown',
      'propertyLocation': 'New York, NY',
      'date': '2024-02-15',
      'time': '14:00',
      'status': 'confirmed',
      'statusText': 'Confirmed',
      'statusColor': Colors.green,
      'propertyImage': '🏢',
      'type': 'Viewing',
      'guests': 2,
    },
    {
      'id': 'BK123457',
      'propertyTitle': 'Luxury Villa with Pool',
      'propertyLocation': 'Miami, FL',
      'date': '2024-02-20',
      'time': '11:00',
      'status': 'pending',
      'statusText': 'Pending',
      'statusColor': Colors.orange,
      'propertyImage': '🏡',
      'type': 'Inspection',
      'guests': 1,
    },
    {
      'id': 'BK123458',
      'propertyTitle': 'Cozy Studio',
      'propertyLocation': 'Boston, MA',
      'date': '2024-02-10',
      'time': '15:30',
      'status': 'completed',
      'statusText': 'Completed',
      'statusColor': Colors.blue,
      'propertyImage': '🏠',
      'type': 'Viewing',
      'guests': 2,
    },
    {
      'id': 'BK123459',
      'propertyTitle': 'Commercial Space',
      'propertyLocation': 'Chicago, IL',
      'date': '2024-02-05',
      'time': '10:00',
      'status': 'cancelled',
      'statusText': 'Cancelled',
      'statusColor': Colors.red,
      'propertyImage': '🏢',
      'type': 'Meeting',
      'guests': 3,
    },
  ];

  List<Map<String, dynamic>> get _filteredBookings {
    switch (_selectedFilter) {
      case 1: // Upcoming
        return _bookings.where((b) => b['status'] == 'confirmed' || b['status'] == 'pending').toList();
      case 2: // Completed
        return _bookings.where((b) => b['status'] == 'completed').toList();
      case 3: // Cancelled
        return _bookings.where((b) => b['status'] == 'cancelled').toList();
      default: // All
        return _bookings;
    }
  }

  String _formatDate(String dateStr) {
    final parts = dateStr.split('-');
    if (parts.length == 3) {
      return '${parts[2]}/${parts[1]}/${parts[0]}';
    }
    return dateStr;
  }

  void _cancelBooking(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cancel Booking'),
        content: Text('Are you sure you want to cancel this booking?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('No'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _bookings[index]['status'] = 'cancelled';
                _bookings[index]['statusText'] = 'Cancelled';
                _bookings[index]['statusColor'] = Colors.red;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Booking cancelled')),
              );
            },
            child: Text('Yes', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Booking History'),
        actions: [
          IconButton(
            icon: Icon(Icons.calendar_today),
            onPressed: () {
              // Open calendar view
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips
          Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            color: Colors.grey[50],
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All', 0),
                  _buildFilterChip('Upcoming', 1),
                  _buildFilterChip('Completed', 2),
                  _buildFilterChip('Cancelled', 3),
                ],
              ),
            ),
          ),

          // Statistics
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.blue[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  value: _bookings.length.toString(),
                  label: 'Total',
                ),
                _buildStatItem(
                  value: _bookings.where((b) => b['status'] == 'confirmed').length.toString(),
                  label: 'Confirmed',
                ),
                _buildStatItem(
                  value: _bookings.where((b) => b['status'] == 'pending').length.toString(),
                  label: 'Pending',
                ),
              ],
            ),
          ),

          // Bookings List
          Expanded(
            child: _filteredBookings.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 20),
                  Text(
                    'No bookings found',
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Book your first property viewing',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _filteredBookings.length,
              itemBuilder: (context, index) {
                return _buildBookingCard(_filteredBookings[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(label),
        selected: _selectedFilter == value,
        onSelected: (selected) {
          setState(() => _selectedFilter = value);
        },
      ),
    );
  }

  Widget _buildStatItem({required String value, required String label}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey[700]),
        ),
      ],
    );
  }

  Widget _buildBookingCard(Map<String, dynamic> booking, int index) {
    final isUpcoming = booking['status'] == 'confirmed' || booking['status'] == 'pending';
    final isCancellable = booking['status'] == 'confirmed' || booking['status'] == 'pending';

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingDetailsScreen(
                bookingId: booking['id'],
                bookingData: booking,
                property: {
                  'title': booking['propertyTitle'],
                  'location': booking['propertyLocation'],
                  'image': booking['propertyImage'],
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
              // Header with Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: booking['statusColor']!.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: booking['statusColor']!),
                    ),
                    child: Text(
                      booking['statusText'],
                      style: TextStyle(
                        color: booking['statusColor'],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    booking['id'],
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              SizedBox(height: 12),

              // Property Info
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        booking['propertyImage'],
                        style: TextStyle(fontSize: 30),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking['propertyTitle'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          booking['propertyLocation'],
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),

              Divider(),
              SizedBox(height: 12),

              // Booking Details
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBookingDetail(
                    icon: Icons.calendar_today,
                    title: 'Date',
                    value: _formatDate(booking['date']),
                  ),
                  _buildBookingDetail(
                    icon: Icons.access_time,
                    title: 'Time',
                    value: booking['time'],
                  ),
                  _buildBookingDetail(
                    icon: Icons.people,
                    title: 'Guests',
                    value: '${booking['guests']}',
                  ),
                ],
              ),
              SizedBox(height: 12),

              // Actions
              if (isCancellable)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _cancelBooking(index),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.red),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    if (isUpcoming)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            // Reschedule booking
                          },
                          child: Text('Reschedule'),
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

  Widget _buildBookingDetail({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}