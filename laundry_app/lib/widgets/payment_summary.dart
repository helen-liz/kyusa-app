import 'package:flutter/material.dart';

class PaymentSummary extends StatelessWidget {
  final int quantity;

  const PaymentSummary({super.key, required this.quantity});

  @override
  Widget build(BuildContext context) {
    int price = 20000;
    int total = price + (quantity * 5000);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Payment Summary",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _row("Price", "$price UGX"),
          _row("Total", "$total UGX"),
        ],
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title), Text(value)],
      ),
    );
  }
}