import 'package:flutter/material.dart';

class TomatoesScreen extends StatefulWidget {
  const TomatoesScreen({Key? key}) : super(key: key);

  @override
  State<TomatoesScreen> createState() => _TomatoesScreenState();
}

class _TomatoesScreenState extends State<TomatoesScreen> {
  int quantity = 70;

  final Color primaryBlue = const Color(0xFF1565C0);

  int pricePerUnit = 500;
  int deliveryFee = 5000;

  int get totalPrice {
    return (quantity * pricePerUnit) + deliveryFee;
  }

  void increment() => setState(() => quantity++);
  void decrement() {
    if (quantity > 1) setState(() => quantity--);
  }

  String formatUGX(int amount) {
    String value = amount.toString();
    String result = "";
    int count = 0;

    for (int i = value.length - 1; i >= 0; i--) {
      count++;
      result = value[i] + result;
      if (count % 3 == 0 && i != 0) {
        result = "," + result;
      }
    }
    return "$result UGX";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 Top Image
            Stack(
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.image, size: 80),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back,
                        color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),

            Container(
              transform: Matrix4.translationValues(0, -20, 0),
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Title
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Tomatoes",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      Text("500 Shs",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Fresh, firm tomatoes with a rich natural flavor. Perfect for sauces, salads, and everyday cooking.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Cart + QTY
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {},
                        child: const Text("Add to Cart"),
                      ),

                      Column(
                        children: [
                          const Text("QTY",
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey)),
                          Row(
                            children: [
                              _btn("-", decrement),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(
                                        horizontal: 8),
                                child: Text(quantity.toString()),
                              ),
                              _btn("+", increment),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Payment
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _row("Price",
                            formatUGX(quantity * pricePerUnit)),
                        _row("Delivery",
                            formatUGX(deliveryFee)),
                        const Divider(),
                        _row("Total",
                            formatUGX(totalPrice),
                            isBold: true),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text("Pay with Mobile money"),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {},
                      child: const Text("Submit"),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _btn(String t, VoidCallback f) {
    return InkWell(
      onTap: f,
      child: Container(
        height: 30,
        width: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius:
              BorderRadius.circular(6),
        ),
        child: Text(t),
      ),
    );
  }

  Widget _row(String t, String v,
      {bool isBold = false}) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(t,
            style: TextStyle(
                color: Colors.grey,
                fontWeight: isBold
                    ? FontWeight.bold
                    : FontWeight.normal)),
        Text(v,
            style: TextStyle(
                fontWeight: isBold
                    ? FontWeight.bold
                    : FontWeight.normal)),
      ],
    );
  }
}