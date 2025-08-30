import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  final String username;
  const Profile({super.key, required this.username});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  late String _editedUsername;
  @override
  void initState() {
    super.initState();
    _editedUsername = widget.username;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 207, 223),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 50,
              backgroundColor: const Color.fromARGB(255, 196, 143, 190),
              child: Icon(Icons.person),
            ),
          ),

          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  TextEditingController controller = TextEditingController(
                    text: widget.username,
                  );

                  return AlertDialog(
                    title: Text("Edit Profile"),
                    content: TextField(
                      controller: controller,
                      decoration: InputDecoration(labelText: "Enter new Email"),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _editedUsername = controller.text;
                          });
                          Navigator.pop(context);
                        },
                        child: Text("Save"),
                      ),
                    ],
                  );
                },
              );
            },
            child: Text("Edit Email/Username"),
          ),

          SizedBox(height: 17),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Email : $_editedUsername",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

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
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: const Color.fromARGB(255, 196, 143, 190),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "123 Nile Street, Cairo, Egypt",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
