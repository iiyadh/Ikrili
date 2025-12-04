import 'package:flutter/material.dart';
import '../../services/booking_service.dart';

class PaymentScreen extends StatefulWidget {
  final double amount;
  final int bookingId;
  final int userId;

  PaymentScreen({
    required this.amount,
    required this.bookingId,
    required this.userId,
  });

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final BookingService _bookingService = BookingService();
  String _selectedMethod = 'credit_card';
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  bool _saveCard = false;
  bool _isProcessing = false;

  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'id': 'credit_card',
      'name': 'Credit/Debit Card',
      'icon': Icons.credit_card,
      'color': Colors.blue,
    },
    {
      'id': 'paypal',
      'name': 'PayPal',
      'icon': Icons.payment,
      'color': Colors.blue[800],
    },
    {
      'id': 'google_pay',
      'name': 'Google Pay',
      'icon': Icons.phone_android,
      'color': Colors.green,
    },
    {
      'id': 'apple_pay',
      'name': 'Apple Pay',
      'icon': Icons.apple,
      'color': Colors.black,
    },
  ];

  final List<Map<String, dynamic>> _savedCards = [
    {
      'type': 'Visa',
      'last4': '4242',
      'expiry': '12/25',
      'name': 'John Doe',
    },
    {
      'type': 'MasterCard',
      'last4': '5555',
      'expiry': '08/24',
      'name': 'John Doe',
    },
  ];

  Future<void> _processPayment() async {
    if (_selectedMethod == 'credit_card') {
      if (_cardNumberController.text.isEmpty ||
          _expiryController.text.isEmpty ||
          _cvvController.text.isEmpty ||
          _nameController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please fill all card details')),
        );
        return;
      }
    }

    setState(() => _isProcessing = true);

    try {
      final result = await _bookingService.processPayment(
        bookingId: widget.bookingId,
        userId: widget.userId,
        amount: widget.amount,
        paymentMethod: _selectedMethod,
        paymentGateway: _getPaymentGateway(),
      );

      setState(() => _isProcessing = false);

      if (result['success']) {
        _showPaymentSuccess(result['paymentId']);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Payment failed')),
        );
      }
    } catch (e) {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error processing payment: $e')),
      );
    }
  }

  String _getPaymentGateway() {
    switch (_selectedMethod) {
      case 'paypal':
        return 'PayPal';
      case 'google_pay':
        return 'Google Pay';
      case 'apple_pay':
        return 'Apple Pay';
      default:
        return 'Stripe';
    }
  }

  void _showPaymentSuccess(int paymentId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 12),
            Text('Payment Successful'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your payment has been processed successfully.'),
            SizedBox(height: 16),
            Text('Booking ID: BK${widget.bookingId}'),
            Text('Payment ID: PY$paymentId'),
            Text('Amount: \$${widget.amount.toStringAsFixed(2)}'),
            Text('Date: ${DateTime.now().toString().split(' ')[0]}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget _buildCreditCardForm() {
    return Column(
      children: [
        // Card Number
        TextFormField(
          controller: _cardNumberController,
          decoration: InputDecoration(
            labelText: 'Card Number',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.credit_card),
            hintText: '1234 5678 9012 3456',
          ),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 16),

        // Expiry and CVV
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _expiryController,
                decoration: InputDecoration(
                  labelText: 'MM/YY',
                  border: OutlineInputBorder(),
                  hintText: '12/25',
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                controller: _cvvController,
                decoration: InputDecoration(
                  labelText: 'CVV',
                  border: OutlineInputBorder(),
                  hintText: '123',
                ),
                keyboardType: TextInputType.number,
                obscureText: true,
              ),
            ),
          ],
        ),
        SizedBox(height: 16),

        // Name on Card
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: 'Name on Card',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person),
          ),
        ),
        SizedBox(height: 16),

        // Save Card Option
        CheckboxListTile(
          title: Text('Save card for future payments'),
          value: _saveCard,
          onChanged: (value) => setState(() => _saveCard = value!),
        ),
      ],
    );
  }

  Widget _buildSavedCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Saved Cards',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        ..._savedCards.map((card) {
          return Card(
            margin: EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    card['type'][0],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              title: Text('${card['type']} •••• ${card['last4']}'),
              subtitle: Text('Expires ${card['expiry']}'),
              trailing: Radio(
                value: card['last4'],
                groupValue: _cardNumberController.text,
                onChanged: (value) {
                  setState(() {
                    _cardNumberController.text = value.toString();
                    _expiryController.text = card['expiry'];
                    _nameController.text = card['name'];
                  });
                },
              ),
            ),
          );
        }),
        SizedBox(height: 16),
        TextButton.icon(
          onPressed: () {
            // Add new card
          },
          icon: Icon(Icons.add),
          label: Text('Add New Card'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Amount Summary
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
                          'Total Amount',
                          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                        ),
                        Text(
                          '\$${widget.amount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Booking ID: ${widget.bookingId}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            // Payment Methods
            Text(
              'Select Payment Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            ..._paymentMethods.map((method) {
              return Card(
                margin: EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: method['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(method['icon'], color: method['color']),
                  ),
                  title: Text(method['name']),
                  trailing: Radio(
                    value: method['id'],
                    groupValue: _selectedMethod,
                    onChanged: (value) {
                      setState(() => _selectedMethod = value.toString());
                    },
                  ),
                ),
              );
            }),
            SizedBox(height: 20),

            // Credit Card Form or Saved Cards
            if (_selectedMethod == 'credit_card') ...[
              _buildSavedCards(),
              SizedBox(height: 20),
              _buildCreditCardForm(),
            ] else if (_selectedMethod == 'paypal') ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(Icons.payment, size: 60, color: Colors.blue[800]),
                      SizedBox(height: 20),
                      Text(
                        'You will be redirected to PayPal to complete your payment securely.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
            ] else if (_selectedMethod == 'google_pay' || _selectedMethod == 'apple_pay') ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        _selectedMethod == 'google_pay'
                            ? Icons.phone_android
                            : Icons.apple,
                        size: 60,
                        color: _selectedMethod == 'google_pay' ? Colors.green : Colors.black,
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Continue with ${_selectedMethod == 'google_pay' ? 'Google Pay' : 'Apple Pay'}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            SizedBox(height: 30),

            // Terms
            Card(
              color: Colors.grey[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.security, size: 20, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          'Secure Payment',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      '• Your payment is secured with 256-bit SSL encryption\n'
                          '• We do not store your credit card details\n'
                          '• All transactions are protected',
                      style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            // Pay Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _processPayment,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isProcessing
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text(
                  'Pay \$${widget.amount.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}