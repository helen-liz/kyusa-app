import 'package:flutter/material.dart';

class CapsicumScreen extends StatefulWidget {
  const CapsicumScreen({Key? key}) : super(key: key);

  @override
  State<CapsicumScreen> createState() => _CapsicumScreenState();
}

class _CapsicumScreenState extends State<CapsicumScreen> {
  int quantity = 1;

  final int pricePerItem = 500;
  final int deliveryFee = 5000;

  String selectedProvider = "MTN";

  int get subtotal => quantity * pricePerItem;
  int get total => subtotal + deliveryFee;

  void increaseQty() {
    setState(() {
      quantity++;
    });
  }

  void decreaseQty() {
  if (quantity > 1) {
    setState(() {
      quantity--;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// IMAGE PLACEHOLDER
            Center(
              child: Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.image,
                  size: 80,
                  color: Colors.black38,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// TITLE + PRICE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Capsicum",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "500 Shs",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, // BLACK as requested
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              "Fresh, firm capsicum with a strong natural aroma and rich flavor. "
              "Perfect for everyday cooking, soups and stir-fries.",
              style: TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

            /// QUANTITY SECTION
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "QTY",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Row(
                  children: [
                    _qtyButton(Icons.remove, decreaseQty),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        quantity.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    _qtyButton(Icons.add, increaseQty),
                  ],
                )
              ],
            ),

            const SizedBox(height: 25),

            /// PAYMENT SUMMARY
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Payment Summary",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _summaryRow("Price", "$subtotal UGX"),
                  _summaryRow("Delivery", "$deliveryFee UGX"),
                  const Divider(),
                  _summaryRow("Total", "$total UGX", isBold: true),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// MOBILE MONEY
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedProvider,
                  isExpanded: true,
                  items: ["MTN", "Airtel"]
                      .map((provider) => DropdownMenuItem(
                            value: provider,
                            child: Text(
                              provider,
                              style: const TextStyle(color: Colors.black),
                            ),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedProvider = value!;
                    });
                  },
                ),
              ),
            ),

            const Spacer(),

            /// SUBMIT BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // STRICT BLUE
                  foregroundColor: Colors.white, // TEXT WHITE
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.blue,
                      content: Text(
                        "Order submitted via $selectedProvider",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue),
        borderRadius: BorderRadius.circular(6),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.blue),
        onPressed: onTap,
      ),
    );
  }

  Widget _summaryRow(String title, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: Colors.black,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}