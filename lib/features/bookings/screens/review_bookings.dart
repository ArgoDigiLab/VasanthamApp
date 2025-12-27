import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vasantham/theme/colors.dart';

class FareAndRulesPage extends StatelessWidget {
  const FareAndRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text(
          "Fare Details",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        elevation: 0,
      ),

      // ✅ Bottom bar – ONLY Confirm Booking
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                context.push('/confirm-booking');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.yellow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Confirm Booking",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= Trip Details =================
            const Text(
              "Trip Details",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _locationRow(
              color: Colors.green,
              text: "23, Ratthinasamy Puram Rd, Rathina...",
            ),
            const SizedBox(height: 8),
            _locationRow(
              color: Colors.red,
              text: "Yercaud, Yercaud Tamil Nadu India",
            ),

            const SizedBox(height: 12),
            Row(
              children: const [
                Icon(Icons.calendar_today_outlined, size: 18),
                SizedBox(width: 8),
                Text(
                  "20 Dec, 06:45 PM",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ================= Estimated Fare =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Estimated fare",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "₹981",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 6),

            // const Text(
            //   "About 40 km, 1.62 hour",
            //   style: TextStyle(color: Colors.grey),
            // ),
            // const SizedBox(height: 16),
            //
            // _fareRow("Base fare", "₹731"),
            // _fareRow("Driver allowance", "₹250"),
            // _fareRow("Taxes", "₹0"),
            const SizedBox(height: 24),

            // ================= Ride Inclusions =================
            const Text(
              "Ride Inclusions",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _checkItem("Regularly audited cars"),
            _checkItem("24x7 on-road assistance"),
            _checkItem("Real time tracking"),

            const SizedBox(height: 24),

            // ================= Rules & Restrictions =================
            const Text(
              "Rules & Restrictions",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _bulletItem("Excludes toll costs, parking, permits and state tax"),
            _bulletItem("₹100/hr will be charged for additional hours"),
            _bulletItem("₹17.1/km will be charged for extra km"),
            _bulletItem("Driver allowance per 24 hours – ₹250"),
            _bulletItem("Night allowance (11 PM – 06 AM) – ₹200/night"),
            _bulletItem(
              "Extra fare may apply if you don’t end trip at Yercaud",
            ),
          ],
        ),
      ),
    );
  }

  // ================= Helper UI methods =================

  static Widget _locationRow({required Color color, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Icon(Icons.circle, size: 10, color: color),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    );
  }

  static Widget _fareRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label), Text(value)],
      ),
    );
  }

  static Widget _checkItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.check, size: 18, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  static Widget _bulletItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.arrow_right, size: 18, color: Colors.red),
          const SizedBox(width: 6),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
