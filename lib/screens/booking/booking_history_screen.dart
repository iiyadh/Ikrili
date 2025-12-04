import 'package:flutter/material.dart';
import './booking_details_screen.dart';
import '../../services/booking_service.dart';
import '../../models/booking_model.dart';

class BookingHistoryScreen extends StatefulWidget {
  @override
  _BookingHistoryScreenState createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {
  final BookingService _bookingService = BookingService();
  int _selectedFilter = 0; // 0: All, 1: Upcoming, 2: Completed, 3: Cancelled
  List<Booking> _bookings = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  Future<void> _loadBookings() async {
    setState(() => _isLoading = true);
    try {
      final userId = 1; // TODO: Replace with actual logged-in user ID
      final bookings = await _bookingService.getBookingsByUser(userId);
      setState(() {
        _bookings = bookings;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading bookings: $e')),
      );
    }
  }

  List<Map<String, dynamic>> _oldBookings = [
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

  List<Booking> get _filteredBookings {
    switch (_selectedFilter) {
      case 1: // Upcoming
        return _bookings.where((b) => b.status == 'confirmed' || b.status == 'pending').toList();
      case 2: // Completed
        return _bookings.where((b) => b.status == 'completed').toList();
      case 3: // Cancelled
        return _bookings.where((b) => b.status == 'cancelled').toList();
      default: // All
        return _bookings;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _cancelBooking(Booking booking) async {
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

    if (confirmed == true && booking.id != null) {
      try {
        final result = await _bookingService.cancelBooking(
          booking.id!,
          reasonController.text.isEmpty ? 'No reason provided' : reasonController.text,
        );
        if (result['success']) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Booking cancelled successfully')),
          );
          _loadBookings();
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
                  value: _bookings.where((b) => b.status == 'confirmed').length.toString(),
                  label: 'Confirmed',
                ),
                _buildStatItem(
                  value: _bookings.where((b) => b.status == 'pending').length.toString(),
                  label: 'Pending',
                ),
              ],
            ),
          ),

          // Bookings List
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _filteredBookings.isEmpty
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
                    : RefreshIndicator(
                        onRefresh: _loadBookings,
                        child: ListView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: _filteredBookings.length,
                          itemBuilder: (context, index) {
                            return _buildBookingCard(_filteredBookings[index]);
                          },
                        ),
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

  Widget _buildBookingCard(Booking booking) {
    final isUpcoming = booking.status == 'confirmed' || booking.status == 'pending';
    final isCancellable = booking.status == 'confirmed' || booking.status == 'pending';
    
    Color statusColor;
    String statusText;
    
    switch (booking.status.toLowerCase()) {
      case 'confirmed':
        statusColor = Colors.green;
        statusText = 'Confirmed';
        break;
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'Pending';
        break;
      case 'cancelled':
        statusColor = Colors.red;
        statusText = 'Cancelled';
        break;
      case 'completed':
        statusColor = Colors.blue;
        statusText = 'Completed';
        break;
      default:
        statusColor = Colors.grey;
        statusText = booking.status;
    }

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingDetailsScreen(
                bookingId: booking.id!,
                bookingData: {
                  'id': booking.id,
                  'date': booking.bookingDate,
                  'time': booking.bookingTime,
                  'guests': booking.guests,
                  'purpose': booking.purpose,
                  'notes': booking.notes,
                },
                property: {
                  'id': booking.propertyId,
                  'title': 'Property #${booking.propertyId}', // TODO: Load actual property details
                  'location': 'Location',
                  'image': '🏠',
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
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: statusColor),
                    ),
                    child: Text(
                      statusText,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    'BK${booking.id}',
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
                        '🏠',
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
                          'Property #${booking.propertyId}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          booking.purpose,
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
                    value: _formatDate(booking.bookingDate),
                  ),
                  _buildBookingDetail(
                    icon: Icons.access_time,
                    title: 'Time',
                    value: booking.bookingTime,
                  ),
                  _buildBookingDetail(
                    icon: Icons.people,
                    title: 'Guests',
                    value: '${booking.guests}',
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
                        onPressed: () => _cancelBooking(booking),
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