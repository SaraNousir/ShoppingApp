import 'package:flutter/material.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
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
                Icons.contact_mail_rounded,
                color: const Color.fromARGB(255, 196, 143, 190),
                size: 170,
              ),
            ),
          ),

          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(
                  Icons.phone,
                  color: const Color.fromARGB(255, 196, 143, 190),
                ),
                SizedBox(width: 10),
                Text("+20 123 456 7890", style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(
                  Icons.email,
                  color: const Color.fromARGB(255, 196, 143, 190),
                ),
                SizedBox(width: 10),
                Text("StyleHub@gmail.com", style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  TextEditingController messageController =
                      TextEditingController();
                  return AlertDialog(
                    title: Text("Send Message"),
                    content: TextField(
                      controller: messageController,
                      decoration: InputDecoration(
                        hintText: "Type your message here...",
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 4,
                    ),

                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),

                      ElevatedButton(
                        onPressed: () {
                          String message = messageController.text;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Message sent $message")),
                          );
                          Navigator.pop(context);
                        },
                        child: Text("Send"),
                      ),
                    ],
                  );
                },
              );
            },
            child: Text("Send Message"),
          ),
        ],
      ),
    );
  }
}
