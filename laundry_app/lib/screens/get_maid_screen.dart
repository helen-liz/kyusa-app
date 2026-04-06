import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class GetMaidScreen extends StatefulWidget {
  const GetMaidScreen({Key? key}) : super(key: key);

  @override
  State<GetMaidScreen> createState() => _GetMaidScreenState();
}

class _GetMaidScreenState extends State<GetMaidScreen>
    with SingleTickerProviderStateMixin {
  int quantity = 1;
  String selectedGender = "Male";
  bool mobileMoneyExpanded = false;
  bool isSubscription = false;

  final Color primaryBlue = const Color(0xFF1565C0);

  int pricePerWorker = 20000;
  int subscriptionFee = 5000;

  final formatter = NumberFormat("#,###");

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
    return "${formatter.format(amount)} UGX";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/cleaning.jpg"),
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
                  // HEADER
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
                          const Text("Get a maid",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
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

                  const Text("Select the number of workers",
                      style: TextStyle(color: Colors.grey)),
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
                            Text("Get a maid",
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

                      Column(
                        children: [
                          const Text("QTY",
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _animatedQtyButton("-", decrement),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(
                                        horizontal: 8),
                                child: Text(quantity.toString()),
                              ),
                              _animatedQtyButton("+", increment),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Text("Gender"),
                      const SizedBox(width: 20),
                      _genderButton("Female"),
                      const SizedBox(width: 10),
                      _genderButton("Male"),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // PAYMENT SUMMARY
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

                  // MOBILE MONEY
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
                          if (mobileMoneyExpanded) ...[
                            const SizedBox(height: 10),
                            TextField(
                              decoration: InputDecoration(
                                hintText:
                                    "Enter phone number",
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                          8),
                                ),
                              ),
                              keyboardType:
                                  TextInputType.phone,
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    primaryBlue,
                              ),
                              onPressed: () {
                                // 🔥 PAYMENT LOGIC PLACEHOLDER
                                ScaffoldMessenger.of(
                                        context)
                                    .showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          "Payment request sent")),
                                );
                              },
                              child:
                                  const Text("Pay Now"),
                            )
                          ]
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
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
                      child: const Text("Submit",
                          style: TextStyle(fontSize: 16)),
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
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

  // 🔹 ANIMATED QTY BUTTON
  Widget _animatedQtyButton(
      String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius:
              BorderRadius.circular(6),
        ),
        child: Center(child: Text(text)),
      ),
    );
  }

  // 🔹 GENDER BUTTON
  Widget _genderButton(String gender) {
    bool isSelected = selectedGender == gender;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedGender = gender;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryBlue
              : Colors.grey[300],
          borderRadius:
              BorderRadius.circular(8),
        ),
        child: Text(
          gender,
          style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.black),
        ),
      ),
    );
  }
}