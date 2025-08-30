import 'package:flutter/material.dart';
import 'my_cart.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  final List<Map<String, String>> slides = [
    {"image": "assets/Dress11.jpeg", "text": "Elegant Dress Collection"},
    {"image": "assets/Blouse4.jpeg", "text": "New Arrival Styles"},
    {"image": "assets/Skirt6.jpeg", "text": "Chic & Playful"},
    {"image": "assets/Dress9.jpeg", "text": "Morning Glamour"},
  ];
  final List<Map<String, dynamic>> products = [
    {
      "image": "assets/Dress3.jpeg",
      "name": "Morning Glamour-Blue Dress",
      "price": 1000,
    },
    {
      "image": "assets/Dress6.jpeg",
      "name": "Morning Glamour-Rose Dress",
      "price": 1000,
    },
    {
      "image": "assets/Dress10.jpeg",
      "name": "Elegant Dress Collection-Red Dress",
      "price": 2000,
    },
    {
      "image": "assets/Dress8.jpeg",
      "name": "Elegant Dress Collection-Olive Green Dress",
      "price": 2000,
    },
    {
      "image": "assets/Blouse1.jpeg",
      "name": "New Arrival Styles-Brown Blouse",
      "price": 700,
    },
    {
      "image": "assets/Blouse6.jpeg",
      "name": "New Arrival Styles-Cream Blouse",
      "price": 700,
    },
    {
      "image": "assets/Blouse5.jpeg",
      "name": "New Arrival Styles-Yellow Blouse",
      "price": 700,
    },
    {
      "image": "assets/Blouse3.jpeg",
      "name": "New Arrival Styles-Lily Blouse",
      "price": 700,
    },
    {
      "image": "assets/Blouse7.jpeg",
      "name": "New Arrival Styles-Off White Blouse",
      "price": 700,
    },
    {
      "image": "assets/Skirt8.jpeg",
      "name": "Chic & Playful-Pink & White Skirt",
      "price": 500,
    },
    {
      "image": "assets/Skirt7.jpeg",
      "name": "Chic & Playful-Black Skirt",
      "price": 500,
    },
    {
      "image": "assets/Skirt4.jpeg",
      "name": "Chic & Playful-Printed Skirt",
      "price": 500,
    },
    {
      "image": "assets/Skirt9.jpeg",
      "name": "Chic & Playful-Printed Skirt",
      "price": 500,
    },
    {
      "image": "assets/Skirt1.jpeg",
      "name": "Chic & Playful-Rose Skirt",
      "price": 500,
    },
    {
      "image": "assets/Skirt3.jpeg",
      "name": "Chic & Playful-Red Skirt",
      "price": 500,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 207, 223),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                "Best Sellers",
                style: TextStyle(
                  fontSize: 40,
                  color: const Color.fromRGBO(123, 72, 133, 1),
                ),
              ),
            ),
          ),

          Container(
            height: 350,
            margin: EdgeInsets.all(12),
            child: PageView.builder(
              controller: _controller,
              itemCount: slides.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(slides[index]["image"]!, fit: BoxFit.contain),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          color: Colors.black54,
                          padding: EdgeInsets.all(8),
                          child: Text(
                            slides[index]["text"]!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(slides.length, (index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 12 : 8,
                height: _currentPage == index ? 12 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? Colors.pink : Colors.grey,
                  shape: BoxShape.circle,
                ),
              );
            }),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  _controller.previousPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Text("Prev"),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  _controller.nextPage(
                    duration: Duration(microseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Text("Next"),
              ),
            ],
          ),

          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                "Products",
                style: TextStyle(
                  fontSize: 40,
                  color: const Color.fromRGBO(123, 72, 133, 1),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.7,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                  elevation: 4,
                  child: Column(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.asset(
                            products[index]["image"]!,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          products[index]["name"]!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        "Price: ${products[index]["price"]!}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            cartItems.add({
                              "name": products[index]["name"],
                              "price": products[index]["price"],
                            });
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "${products[index]["name"]} added to cart",
                              ),
                            ),
                          );
                        },

                        icon: Icon(Icons.add_shopping_cart, color: Colors.pink),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                "Hot Offers",
                style: TextStyle(
                  fontSize: 40,
                  color: const Color.fromRGBO(123, 72, 133, 1),
                ),
              ),
            ),
          ),

          Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                elevation: 3,
                child: ListTile(
                  title: Text(
                    "50% Off Dresses",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Limited time offer on Dresses"),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.pink],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "50% OFF",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                elevation: 3,
                child: ListTile(
                  title: Text(
                    "Free Shipping Weekend",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("No delivery charges on orders above 50 L.E"),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.pink],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "FREE SHIP",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                elevation: 3,
                child: ListTile(
                  title: Text(
                    "Buy 2 Skirts Get 1 Free",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Special offer on Skirts"),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.pink],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "B2G1",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
