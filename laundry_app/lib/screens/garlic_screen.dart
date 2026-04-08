import 'package:flutter/material.dart';

class GarlicScreen extends StatefulWidget {
  const GarlicScreen({Key? key}) : super(key: key);

  @override
  State<GarlicScreen> createState() => _GarlicScreenState();
}

class _GarlicScreenState extends State<GarlicScreen> {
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
            // 🔹 Top Image + Back
            Stack(
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  color: Colors.grey[300], // placeholder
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
                  // 🔹 Title + Price
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Garlic",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "500 Shs",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Fresh, firm onions with a strong natural aroma and rich flavor. Perfect for everyday cooking, adding depth to soups, stews, sauces, and stir-fries. Carefully selected to ensure freshness and long shelf life.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Add to Cart + QTY
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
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
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _qtyButton("-", decrement),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(
                                        horizontal: 8),
                                child: Text(quantity.toString()),
                              ),
                              _qtyButton("+", increment),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Payment Summary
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
                        const SizedBox(height: 6),
                        _row("Delivery",
                            formatUGX(deliveryFee)),
                        const Divider(),
                        _row("Total",
                            formatUGX(totalPrice),
                            isBold: true),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // 🔹 Mobile Money
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Pay with Mobile money"),
                        Icon(Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Submit
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(
                                vertical: 16),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Submit",
                        style:
                            TextStyle(fontSize: 16),
                      ),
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

  Widget _qtyButton(String text, VoidCallback onTap) {
    return Container(
      height: 30,
      width: 30,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius:
            BorderRadius.circular(6),
      ),
      child: InkWell(
        onTap: onTap,
        child: Center(child: Text(text)),
      ),
    );
  }

  Widget _row(String title, String value,
      {bool isBold = false}) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: TextStyle(
                color: Colors.grey,
                fontWeight: isBold
                    ? FontWeight.bold
                    : FontWeight.normal)),
        Text(value,
            style: TextStyle(
                fontWeight: isBold
                    ? FontWeight.bold
                    : FontWeight.normal)),
      ],
    );
  }
}