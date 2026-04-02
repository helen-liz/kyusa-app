import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  Widget headerSection() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Hello, Martine",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 4),
          Text(
            "Get The Help You Need",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F766E),
            ),
          ),
        ],
      ),
      CircleAvatar(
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
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            decoration: InputDecoration(
              icon: Icon(Icons.search),
              hintText: "Search for services",
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      SizedBox(width: 10),

      Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color(0xFF0F766E),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.wallet, color: Colors.white),
      ),

      SizedBox(width: 10),

      Stack(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.shopping_cart_outlined),
          ),
          Positioned(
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

  List services = [
    {
      "title": "Laundry",
      "subtitle": "washing and Ironing",
      "image": "assets/laundry.jpeg"
    },
    {
      "title": "Car wash",
      "subtitle": "Interior and exterior",
      "image": "assets/car.jpeg"
    },
    {
      "title": "Gardening",
      "subtitle": "Compound work, digging",
      "image": "assets/garden.jpeg"
    },
    {
      "title": "Construction",
      "subtitle": "Site workers",
      "image": "assets/construction.jpeg"
    },
    {
      "title": "House Help",
      "subtitle": "Maids and house boys",
      "image": "assets/clean.jpeg"
    },
    {
      "title": "Compound Care",
      "subtitle": "Maids and house boys",
      "image": "assets/clean.jpg"
    },
  ];

  return GridView.builder(
    itemCount: services.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.9,
    ),
    itemBuilder: (context, index) {

      var service = services[index];

      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                service["image"],
                height: 90,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    service["title"],
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 4),

                  Text(
                    service["subtitle"],
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey),
                  )
                ],
              ),
            )
          ],
        ),
      );
    },
  );
}
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.location_on_outlined), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ""),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              headerSection(),
              SizedBox(height: 20),
              searchSection(),
              SizedBox(height: 20),
              Expanded(child: serviceGrid()),
            ],
          ),
        ),
      ),
    );
  }
}
