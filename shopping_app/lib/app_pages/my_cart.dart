import 'package:flutter/material.dart';

List<Map<String, dynamic>> cartItems = [];

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  double getTotalPrice() {
    double sum = 0;
    for (var item in cartItems) {
      sum += item["price"] ?? 0;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 207, 223),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 240, 145, 176),
        centerTitle: true,
        title: Text(
          "StyleHub",
          style: TextStyle(color: const Color.fromARGB(255, 255, 234, 253)),
        ),
      ),
      body: ListView(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                Icons.shopping_basket_outlined,
                color: const Color.fromARGB(255, 196, 143, 190),
                size: 170,
              ),
            ),
          ),

          SizedBox(height: 10),
          Column(
            children: [
              cartItems.isEmpty
                  ? Center(
                      child: Text(
                        "🛒Your cart is empty!",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        return ListTile(
                          leading: Icon(
                            Icons.shopping_bag_rounded,
                            color: const Color.fromARGB(255, 196, 143, 190),
                          ),
                          title: Text(item["name"]),
                          subtitle: Text("Price: ${item["price"]}"),
                          trailing: IconButton(
                            onPressed: () {
                              setState(() {
                                cartItems.removeAt(index);
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Item removed from cart ✔️"),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.delete_forever_rounded,
                              color: const Color.fromARGB(164, 233, 34, 167),
                            ),
                          ),
                        );
                      },
                    ),
            ],
          ),

          SizedBox(height: 30),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total : ${getTotalPrice()}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Checkout pressed ✔️")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 196, 143, 190),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text("Cheakout"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
