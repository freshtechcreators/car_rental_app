import 'package:car_rental_app/pages/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class PaymentStatusPage extends StatelessWidget {
  final int totalPrice;
  final Map<String, dynamic> car;
  final String pickUpDate;
  final String returnDate;

  const PaymentStatusPage({
    Key? key,
    required this.totalPrice,
    required this.car,
    required this.pickUpDate,
    required this.returnDate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const double serviceFee = 15;
    double amount = totalPrice - serviceFee;
    String transactionId = "#T${DateTime.now().millisecondsSinceEpoch}";
    String transactionDate =
        "${DateTime.now().day} ${_monthName(DateTime.now().month)} ${DateTime.now().year} - "
        "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}";
    String formatDate(String date) {
      // Parse your "18/8/2025 4:02 PM"
      final parsedDate = DateFormat("d/M/yyyy h:mm a").parse(date);

      // Format to "18 Aug 25"
      return DateFormat("dd MMM yy").format(parsedDate);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Payment Status",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.more_horiz, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Success Icon
            Center(
              child: Lottie.asset(
                "lib/assets/Order_completed.json",  // or use Lottie.network("URL")
                width: 150,
                height: 150,
                repeat: true, // play only once
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Payment successful",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "Your car rent Booking has been successfully",
              style: TextStyle(color: Colors.black54),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 25),

            // Booking Information
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildRow("Car Model", car["name"] ?? "Unknown"),
                  const SizedBox(height: 10),
                  _buildRow("Rental Date", "${formatDate(pickUpDate)} - ${formatDate(returnDate)}"),
                  const SizedBox(height: 10),
                  _buildRow("Name", "FreshTech"),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Transaction Details
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Transaction detail",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildRow("Transaction ID", transactionId),
                  const SizedBox(height: 10),
                  _buildRow("Transaction Date", transactionDate),
                  const SizedBox(height: 10),
                  _buildRow("Payment Method", "Mastercard •••• 225"),
                  const Divider(height: 30, color: Colors.black26),
                  _buildRow("Amount", "₹$amount"),
                  const SizedBox(height: 10),
                  _buildRow("Service fee", "₹$serviceFee"),
                  const SizedBox(height: 10),
                  _buildRow("Tax", "₹0"),
                  const Divider(height: 30, color: Colors.black26),
                  _buildRow("Total amount", "₹$totalPrice",
                      isBold: true, fontSize: 18),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // New Action Buttons
            _buildActionButton(
              icon: Icons.download,
              text: "Download Receipt",
              onPressed: () {
                // Handle download receipt
              },
            ),
            const SizedBox(height: 15),
            _buildActionButton(
              icon: Icons.share,
              text: "Share Your Receipt",
              onPressed: () {
                // Handle share receipt
              },
            ),
            const SizedBox(height: 15),
            _buildActionButton(
              icon: Icons.home,
              text: "Back to Home",
              isFilled: false,
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String text,
    required VoidCallback onPressed,
    bool isFilled = true,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: isFilled ? Colors.white : Colors.black,
          backgroundColor: isFilled ? Colors.black : Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isFilled
                ? BorderSide.none
                : const BorderSide(color: Colors.black),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 10),
            Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value,
      {bool isBold = false, double fontSize = 14}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.black87,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  String _monthName(int month) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
  }
}

class AnimatedVerifiedIcon extends StatefulWidget {
  const AnimatedVerifiedIcon({super.key});

  @override
  _AnimatedVerifiedIconState createState() => _AnimatedVerifiedIconState();
}

class _AnimatedVerifiedIconState extends State<AnimatedVerifiedIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut, // bounce effect
    );

    _controller.forward(); // start animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: const Icon(
        Icons.verified,
        size: 80,
        color: Colors.green,
      ),
    );
  }
}