import 'package:car_rental_app/pages/payment_status_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ConfirmationPage extends StatelessWidget {
  final int totalPrice;
  final Map<String, dynamic> car;
  final String pickUpDate;
  final String returnDate;

  const ConfirmationPage({super.key, required this.totalPrice, required this.car,  required this.pickUpDate,
    required this.returnDate,});

  @override
  Widget build(BuildContext context) {
    // Service fee (fixed)
    const double serviceFee = 15;
    double finalAmount = totalPrice + serviceFee;
    String formatDate(String date) {
      // Parse your "18/8/2025 4:02 PM"
      final parsedDate = DateFormat("d/M/yyyy h:mm a").parse(date);

      // Format to "18 Aug 25"
      return DateFormat("dd MMM yy").format(parsedDate);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Confirmation",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.more_vert, color: Colors.black),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress bar like (Booking details -> Payment methods -> Confirmation)
            StepProgress(
              steps: ["Booking details", "Payment methods", "Confirmation"],
              currentStep: 2, // change to 1 or 2 to highlight progress
            ),
            const SizedBox(height: 16),

            // Car Image (from assets, since your list uses local assets)
            Center(
              child: Image.asset(
                car["image"], // ✅ dynamic
                height: 160,
              ),
            ),
            const SizedBox(height: 10),

            // Car Title + Rating
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(car["name"], // ✅ dynamic
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(
                        "${car["seats"]} • Available in ${car["location"]}", // ✅ dynamic
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        Text(car["rating"], // ✅ dynamic
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        const Icon(Icons.star, color: Colors.orange, size: 18),
                      ],
                    ),
                    const Text("(100+ Reviews)", // You can also pass reviews count dynamically
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                )
              ],
            ),

            const SizedBox(height: 20),
            const Divider(),

            // Booking Information
            const Text("Booking information",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            buildBookingRow("Booking ID", "00451"),
            buildBookingRow("Name", "FreshTech"),
            buildBookingRow("Pick up Date", formatDate(pickUpDate)),
            buildBookingRow("Return Date", formatDate(returnDate)),
            buildBookingRow("Location", car["location"], // ✅ dynamic
                icon: Icons.location_on),

            const SizedBox(height: 20),
            const Divider(),

            // Payment Info
            const Text("Payment",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            buildBookingRow("Trx ID", "#141mtslv5854d58",
                valueStyle: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black)),
            buildBookingRow("Amount", "₹${totalPrice.toStringAsFixed(2)}"),
            buildBookingRow("Service fee", "₹${serviceFee.toStringAsFixed(2)}"),
            const Divider(thickness: 1, height: 20),
            buildBookingRow("Total amount", "₹${finalAmount.toStringAsFixed(2)}",
                valueStyle: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),

            const SizedBox(height: 15),

            // Payment method
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Payment with",
                    style:
                    TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                Image.asset("lib/assets/mastercard.png",
                  height: 30,
                  width: 50,
                )
              ],
            ),

            const SizedBox(height: 30),

            // Confirm Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentStatusPage(
                        totalPrice: finalAmount.toInt(), // ✅ pass final amount
                        car: car,
                        pickUpDate: pickUpDate,
                        returnDate: returnDate,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Confirm",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Stepper row builder
  Widget buildStep(String title, bool done) {
    return Column(
      children: [
        Icon(Icons.check_circle,
            color: done ? Colors.black : Colors.grey, size: 20),
        const SizedBox(height: 4),
        Text(title,
            style: TextStyle(
                fontSize: 12,
                color: done ? Colors.black : Colors.grey,
                fontWeight: done ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }

  // Reusable Booking Row
  Widget buildBookingRow(String key, String value,
      {IconData? icon, TextStyle? valueStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• $key", style: const TextStyle(color: Colors.black54)),
          const Spacer(),
          if (icon != null) Icon(icon, size: 16, color: Colors.grey),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: valueStyle ??
                  const TextStyle(color: Colors.black, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class StepProgress extends StatelessWidget {
  final List<String> steps;
  final int currentStep; // index of active step

  const StepProgress({
    super.key,
    required this.steps,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Circles + Lines
        Row(
          children: List.generate(steps.length * 2 - 1, (index) {
            if (index.isEven) {
              // Circle
              int stepIndex = index ~/ 2;
              bool active = stepIndex <= currentStep;
              return stepCircle(active);
            } else {
              // Line between circles
              int lineIndex = (index - 1) ~/ 2;
              bool active = lineIndex < currentStep;
              return stepLine(active);
            }
          }),
        ),
        const SizedBox(height: 8),
        // Labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: steps.asMap().entries.map((entry) {
            int idx = entry.key;
            String title = entry.value;
            bool active = idx <= currentStep;
            return Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
                color: active ? Colors.black : Colors.grey,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget stepCircle(bool active) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: active ? Colors.black : Colors.grey,
          width: 4,
        ),
      ),
    );
  }

  Widget stepLine(bool active) {
    return Expanded(
      child: Container(
        height: 2,
        color: active ? Colors.black : Colors.grey,
      ),
    );
  }
}
