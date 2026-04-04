import 'package:flutter/material.dart';
import '../widgets/quantity_selector.dart';
import '../widgets/payment_summary.dart';
class ServiceDetailsScreen extends StatefulWidget {
  const ServiceDetailsScreen({super.key});

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Column(
        children: [
          // 🔝 Top Image Section
          Stack(
            children: [
              Image.asset(
                'assets/cleaning.jpg',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const Positioned(
                top: 40,
                left: 16,
                child: Icon(Icons.arrow_back, color: Colors.white),
              ),
              const Positioned(
                top: 40,
                left: 120,
                child: Text(
                  "Window Cleaning",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Service Title
                  const Text(
                    "Window Cleaning",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text("Tewekoya, Make life Easy"),

                  const SizedBox(height: 10),

                  // Buttons
                  Row(
                    children: [
                      _chip("Subscription"),
                      const SizedBox(width: 10),
                      _chip("Onetime off", active: true),
                    ],
                  ),

                  const SizedBox(height: 20),
                  const Divider(),

                  const Text("Select the number of workers"),

                  const SizedBox(height: 10),

                  // Worker row
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/cleaner.png',
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Window Cleaning",
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(
                              "Need help with house work",
                              style: TextStyle(fontSize: 12),
                            )
                          ],
                        ),
                      ),

                      // Quantity selector
                      QuantitySelector(
                        value: quantity,
                        onChanged: (val) {
                          setState(() => quantity = val);
                        },
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  PaymentSummary(quantity: quantity),

                  const Spacer(),

                  // Payment Method
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Pay with Mobile money"),
                        Icon(Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Submit button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal[800],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {},
                      child: const Text("Submit"),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _chip(String text, {bool active = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: active ? Colors.teal : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: active ? Colors.white : Colors.black),
      ),
    );
  }
}