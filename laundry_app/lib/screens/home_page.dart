import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String userEmail;


  const HomePage({super.key, required this.userEmail});
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }

  Widget headerSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ✅ Dynamic name
            Text(
              "Hello, $userEmail",
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            const Text(
              "Get The Help You Need",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F766E),
              ),
            ),
          ],
        ),
        const CircleAvatar(
          radius: 22,
          backgroundImage: NetworkImage(
              "https://randomuser.me/api/portraits/men/32.jpg"),
        )
      ],
    );
  }

  Widget searchSection() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search),
                hintText: "Search for services",
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF0F766E),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.wallet, color: Colors.white),
        ),

        const SizedBox(width: 10),

        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            const Positioned(
              right: 2,
              top: 2,
              child: CircleAvatar(
                radius: 8,
                backgroundColor: Colors.black,
                child: Text(
                  "2",
                  style: TextStyle(fontSize: 10, color: Colors.white),
                ),
              ),
            )
          ],
        )
      ],
    );
  }

  Widget serviceGrid() {
    /// ✅ Typed list
    final List<Map<String, String>> services = [
      {
        "title": "Laundry",
        "subtitle": "Washing and Ironing",
        "image": "assets/images/clean.jpg"
      
      },
      {
        "title": "Car wash",
        "subtitle": "Interior and exterior",
        "image": "assets/images/car.jpg",
        "height": "90"
      },
      {
        "title": "Gardening",
        "subtitle": "Compound work, digging",
        "image": "assets/images/garden.jpg"
         
      },
      {
        "title": "Construction",
        "subtitle": "Site workers",
        "image": "assets/images/construction.jpg"
        

      },

      {
        "title": "Construction",
        "subtitle": "Site workers",
        "image": "assets/images/untitled.jpg"
      }
  
    ];

    return GridView.builder(
      itemCount: services.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.9,
      ),
    
      itemBuilder: (context, index) {
        final service = services[index];
      
     return Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(15),
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 5,
        offset: Offset(0, 2),
      )
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [

      // 🔥 FIXED IMAGE HEIGHT (IMPORTANT)
      ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
        child: Image.asset(
          service["image"]!,
          height: 80,   // 👈 controls size
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),

      Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              service["title"]!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              service["subtitle"]!,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);


      },
    );
  }
}