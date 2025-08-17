import 'package:car_rental_app/pages/payment_method_screen.dart';
import 'package:flutter/material.dart';

class BookingDetailsPage extends StatefulWidget {
  final Map<String, dynamic> car;

  const BookingDetailsPage({super.key, required this.car});

  @override
  State<BookingDetailsPage> createState() => _BookingDetailsPageState();
}

class _BookingDetailsPageState extends State<BookingDetailsPage> {
  bool withDriver = false;
  String gender = "Male";
  String duration = "Day";
  DateTime? pickUpDate; // store pickup date globally
  DateTime? returnDate; // store return date globally
  TextEditingController pickUpController = TextEditingController();
  TextEditingController returnController = TextEditingController();

  int calculateTotalPrice() {
    if (pickUpDate == null || returnDate == null) {
      return _extractPrice(widget.car["price"].toString());
    }

    final difference = returnDate!.difference(pickUpDate!);

    int basePrice = _extractPrice(widget.car["price"].toString()); // 👈 clean number
    int total = basePrice;

    switch (duration) {
      case "Hour":
        int hours = difference.inHours;
        if (hours < 1) hours = 1; // minimum 1 hour
        total = basePrice * hours;
        break;
      case "Day":
        int days = difference.inDays;
        if (days < 1) days = 1; // minimum 1 day
        total = basePrice * days;
        break;
      case "Weekly":
        int weeks = (difference.inDays / 7).ceil();
        if (weeks < 1) weeks = 1;
        total = basePrice * weeks;
        break;
      case "Monthly":
        int months = (difference.inDays / 30).ceil();
        if (months < 1) months = 1;
        total = basePrice * months;
        break;
    }

    return total;
  }

  /// Helper: Extract only digits from string
  int _extractPrice(String price) {
    final digits = price.replaceAll(RegExp(r'[^0-9]'), ''); // keep only numbers
    if (digits.isEmpty) return 0;
    return int.parse(digits);
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Details"),
        centerTitle: true,
        actions: const [
          Icon(Icons.more_horiz),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Booking Steps Progress
            StepProgress(
              steps: ["Booking details", "Payment methods", "Confirmation"],
              currentStep: 0, // change to 1 or 2 to highlight progress
            ),
            const SizedBox(height: 20),

            // Driver Option
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Book with driver",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text("Don't have a driver? book with driver.",
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  Switch(
                    value: withDriver,
                    onChanged: (val) {
                      setState(() => withDriver = val);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Personal Details
            buildTextField("Full Name*", "Enter your full name", Icons.person),
            const SizedBox(height: 15),
            buildTextField("Email Address*", "Enter your email", Icons.email),
            const SizedBox(height: 15),
            buildTextField("Contact*", "Enter your contact number", Icons.phone),
            const SizedBox(height: 20),

            // Gender
            const Text("Gender",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                genderChip("Male", Icons.male),
                const SizedBox(width: 10),
                genderChip("Female", Icons.female),
                const SizedBox(width: 10),
                genderChip("Others", Icons.transgender),
              ],
            ),
            const SizedBox(height: 20),

            // Rental Duration
            const Text("Rental Date & Time",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                durationChip("Hour"),
                const SizedBox(width: 10),
                durationChip("Day"),
                const SizedBox(width: 10),
                durationChip("Weekly"),
                const SizedBox(width: 10),
                durationChip("Monthly"),
              ],
            ),
            const SizedBox(height: 15),

            // Date Pickers
            Row(
              children: [
                Expanded(
                  child: buildDateField(context, "Pick up Date", "19/ January /2024", pickUpController, isReturn: false),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: buildDateField(context, "Return Date", "22/ January /2024", returnController, isReturn: true),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Location
          buildInfoCard(
            "Car Location",
            widget.car["location"] ?? "Tenkasi",
            Icons.location_on,
          ),

          const SizedBox(height: 30),

            // Pay Now Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                // In your ElevatedButton's onPressed:
                onPressed: () {
                  // Validate dates
                  if (pickUpDate == null || returnDate == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please select both pickup and return dates'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return;
                  }

                  // Validate return date is after pickup date
                  if (returnDate!.isBefore(pickUpDate!) || returnDate!.isAtSameMomentAs(pickUpDate!)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Return date must be after pickup date'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return;
                  }

                  int price = calculateTotalPrice();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentMethodsPage(
                        totalPrice: price,
                        car: widget.car,
                        pickUpDate: pickUpController.text,
                        returnDate: returnController.text,
                      ),
                    ),
                  );
                },
                child: Text(
                  "₹${calculateTotalPrice()}   Pay Now",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

            ),
          ],
        ),
      ),
    );
  }


  Widget stepDivider() {
    return Expanded(
      child: Container(
        height: 2,
        color: Colors.black,
      ),
    );
  }



  Widget buildInfoCard(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Icon inside a rounded background
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.black, size: 28),
            ),
            const SizedBox(width: 16),

            // Texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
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



  Widget buildTextField(String label, String hint, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildDateField(
      BuildContext context,
      String label,
      String hint,
      TextEditingController controller, {
        bool isReturn = false,
      }) {
    final bool isSelected = isReturn ? returnDate != null : pickUpDate != null;
    final bool isInvalid = isReturn &&
        returnDate != null &&
        pickUpDate != null &&
        returnDate!.isBefore(pickUpDate!.add(const Duration(days: 1)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            if (!isSelected)
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text('*', style: TextStyle(color: Colors.red)),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: true,
          onTap: () async {
            final DateTime now = DateTime.now();
            DateTime firstDate;

            if (isReturn) {
              firstDate = pickUpDate?.add(const Duration(days: 1)) ??
                  now.add(const Duration(days: 1));
            } else {
              firstDate = now.add(const Duration(days: 1));
            }

            final DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: firstDate,
              firstDate: firstDate,
              lastDate: DateTime(2101),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: const ColorScheme.light(
                      primary: Colors.black,
                      onPrimary: Colors.white,
                      onSurface: Colors.black,
                    ),
                  ),
                  child: child!,
                );
              },
            );

            if (pickedDate != null) {
              final TimeOfDay? pickedTime = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: const ColorScheme.light(
                        primary: Colors.black,
                        onPrimary: Colors.white,
                        onSurface: Colors.black,
                      ),
                    ),
                    child: child!,
                  );
                },
              );

              if (pickedTime != null) {
                final DateTime fullDateTime = DateTime(
                  pickedDate.year,
                  pickedDate.month,
                  pickedDate.day,
                  pickedTime.hour,
                  pickedTime.minute,
                );

                setState(() {
                  if (!isReturn) {
                    pickUpDate = fullDateTime;
                    // Clear return date if pickup changes
                    if (returnDate != null && returnDate!.isBefore(fullDateTime.add(const Duration(days: 1)))) {
                      returnDate = null;
                      returnController.clear();
                    }
                  } else {
                    returnDate = fullDateTime;
                  }

                  controller.text =
                  "${fullDateTime.day}/${fullDateTime.month}/${fullDateTime.year} "
                      "${pickedTime.format(context)}";
                });
              }
            }
          },
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: const Icon(Icons.calendar_today),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: isInvalid ? Colors.red : (isSelected ? Colors.grey : Colors.red),
                width: isInvalid || !isSelected ? 1.5 : 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: isInvalid ? Colors.red : (isSelected ? Colors.grey : Colors.red),
                width: isInvalid || !isSelected ? 1.5 : 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.black,
                width: 1.5,
              ),
            ),
            errorText: isInvalid
                ? 'Return date must be after pickup date'
                : !isSelected ? 'Please select a date' : null,
            errorStyle: const TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }


  Widget genderChip(String text, IconData icon) {
    final selected = gender == text;
    return ChoiceChip(
      avatar: Icon(icon, size: 18, color: selected ? Colors.white : Colors.black),
      label: Text(text),
      selected: selected,
      selectedColor: Colors.black,
      onSelected: (_) => setState(() => gender = text),
      labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
    );
  }

  Widget durationChip(String text) {
    final selected = duration == text;
    return ChoiceChip(
      label: Text(text),
      selected: selected,
      selectedColor: Colors.black,
      onSelected: (_) => setState(() => duration = text),
      labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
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

