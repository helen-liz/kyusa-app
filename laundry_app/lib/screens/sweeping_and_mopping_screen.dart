import 'package:flutter/material.dart';

class SweepingMoppingScreen extends StatefulWidget {
  const SweepingMoppingScreen({Key? key}) : super(key: key);

  @override
  State<SweepingMoppingScreen> createState() =>
      _SweepingMoppingScreenState();
}

class _SweepingMoppingScreenState
    extends State<SweepingMoppingScreen> {
  int quantity = 1;
  bool isSubscription = false;
  bool mobileMoneyExpanded = false;

  final Color primaryBlue = const Color(0xFF1565C0);

  int pricePerWorker = 20000;
  int subscriptionFee = 5000;

  int get totalPrice {
    int total = quantity * pricePerWorker;
    if (isSubscription) total += subscriptionFee;
    return total;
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
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage("assets/images/cleaning.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back,
                        color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),

            // 🔹 Content
            Container(
              transform: Matrix4.translationValues(0, -30, 0),
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Header
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundImage:
                            AssetImage("assets/images/maid.jpg"),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Sweeping & mopping",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "Tewekoya, Make life Easy",
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              _planButton("Subscription", true),
                              const SizedBox(width: 6),
                              _planButton("Onetime off", false),
                            ],
                          )
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 20),
                  const Divider(),

                  const Text(
                    "Select the number of workers",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundImage:
                            AssetImage("assets/images/maid.jpg"),
                      ),
                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: const [
                            Text("Sweeping & Mopping",
                                style: TextStyle(
                                    fontWeight:
                                        FontWeight.bold)),
                            SizedBox(height: 4),
                            Text(
                              "Need help with, House work we are here to help.",
                              style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12),
                            ),
                          ],
                        ),
                      ),

                      // 🔹 QTY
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
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Price",
                                style:
                                    TextStyle(color: Colors.grey)),
                            Text(formatUGX(
                                pricePerWorker * quantity)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Total",
                                style: TextStyle(
                                    fontWeight:
                                        FontWeight.bold)),
                            Text(formatUGX(totalPrice),
                                style: const TextStyle(
                                    fontWeight:
                                        FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // 🔹 Mobile Money
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        mobileMoneyExpanded =
                            !mobileMoneyExpanded;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: [
                              const Text(
                                  "Pay with Mobile money"),
                              Icon(mobileMoneyExpanded
                                  ? Icons.keyboard_arrow_up
                                  : Icons
                                      .keyboard_arrow_down),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Submit Button (FIXED VISIBILITY)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor:
                            Colors.white, // 👈 FIX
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

  // 🔹 PLAN BUTTON
  Widget _planButton(String text, bool value) {
    bool isSelected = isSubscription == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          isSubscription = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryBlue
              : Colors.grey[300],
          borderRadius:
              BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.black,
              fontSize: 12),
        ),
      ),
    );
  }

  // 🔹 QTY BUTTON
  Widget _qtyButton(
      String text, VoidCallback onTap) {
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
}