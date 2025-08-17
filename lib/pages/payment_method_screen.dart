import 'package:flutter/material.dart';

import 'confirmation_screen.dart';

class PaymentMethodsPage extends StatelessWidget {
  final int totalPrice;
  final Map<String, dynamic> car;
  final String pickUpDate;
  final String returnDate;

  const PaymentMethodsPage({Key? key, required this.totalPrice, required this.car,  required this.pickUpDate,
    required this.returnDate,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Payment Methods",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Indicator
            StepProgress(
              steps: ["Booking details", "Payment methods", "Confirmation"],
              currentStep: 1, // change to 1 or 2 to highlight progress
            ),
            const SizedBox(height: 30),

            // Card Preview
            _buildCardPreview(),
            const SizedBox(height: 30),

            // Payment Methods Section
            _buildPaymentMethodsSection(),
            const SizedBox(height: 30),

            // Total and Continue Button
            _buildTotalAndContinueButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStepCircle(bool active, {required bool completed}) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: active ? Colors.black : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: active ? Colors.black : Colors.grey,
          width: 1.5,
        ),
      ),
      child: completed
          ? const Icon(Icons.check, size: 14, color: Colors.white)
          : null,
    );
  }

  Widget _buildStepLine() {
    return Expanded(
      child: Container(
        height: 2,
        color: Colors.black,
        margin: const EdgeInsets.symmetric(horizontal: 4),
      ),
    );
  }

  Widget _buildCardPreview() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: AssetImage("lib/assets/atm_card.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildPaymentMethodsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Payment Method",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),

        // Payment Method Options
        _buildPaymentOption(
          icon: Icons.credit_card,
          title: "Credit/Debit Card",
          isSelected: true,
        ),
        _buildPaymentOption(
          icon: Icons.account_balance_wallet,
          title: "Google Pay",
        ),
        _buildPaymentOption(
          icon: Icons.phone_android,
          title: "PhonePe",
        ),
        _buildPaymentOption(
          icon: Icons.money,
          title: "Cash on Delivery",
        ),

        const SizedBox(height: 25),
        const Text(
          "Card Details",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),

        // Card Details Form
        _buildTextField("Card Number", prefixIcon: Icons.credit_card),
        Row(
          children: [
            Expanded(
              child: _buildTextField("MM/YY"),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _buildTextField("CVV", prefixIcon: Icons.lock),
            ),
          ],
        ),
        _buildTextField("Card Holder Name"),

        const SizedBox(height: 20),
        Row(
          children: [
            Checkbox(
              value: true,
              onChanged: (val) {},
              activeColor: Colors.black,
            ),
            const Text(
              "Save card for future payments",
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentOption({
    required IconData icon,
    required String title,
    bool isSelected = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected ? Colors.black : Colors.grey[300]!,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: isSelected ? Colors.black : Colors.grey),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: isSelected
            ? Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Text(
            "DEFAULT",
            style: TextStyle(color: Colors.white, fontSize: 10),
          ),
        )
            : null,
        onTap: () {},
      ),
    );
  }

  Widget _buildTextField(String label, {IconData? prefixIcon}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.black),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  Widget _buildTotalAndContinueButton(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Total Amount",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "₹$totalPrice",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            minimumSize: const Size(double.infinity, 50),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ConfirmationPage(totalPrice: totalPrice, car: car,  pickUpDate: pickUpDate,
                  returnDate: returnDate,),
              ),
            );
          },
          child: const Text(
            "Confirm Payment",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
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