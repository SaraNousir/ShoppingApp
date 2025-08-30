import 'package:flutter/material.dart';
import 'package:shopping_app/app_pages/app_conant.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool hiddenpass = true;
  bool hidconf = true;
  TextEditingController fullName = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController passConfirm = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 207, 223),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 240, 145, 176),
        centerTitle: true,
        title: Text(
          "Sign Up",
          style: TextStyle(color: const Color.fromARGB(255, 255, 234, 253)),
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: fullName,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Name';
                  }
                  return null;
                },
                decoration: InputDecoration(labelText: ("Full Name")),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  } else if (!value.contains("@")) {
                    return "Email must contain @";
                  }
                  return null;
                },
                decoration: InputDecoration(labelText: ("Email")),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                obscureText: hiddenpass,
                controller: passController,
                validator: (value) {
                  if (value != null && value.length < 6) {
                    return 'password must conain at lest 6 numbers or characters';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: ("Password"),
                  suffixIcon: IconButton(
                    onPressed: () {
                      toggledpassword();
                    },
                    icon: Icon(
                      hiddenpass ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                obscureText: hidconf,
                controller: passConfirm,
                validator: (value) {
                  if (value != null && value != passController.text) {
                    return 'Must match your Password';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: ("Confirm Password"),
                  suffixIcon: IconButton(
                    onPressed: () {
                      toconfirm();
                    },
                    icon: Icon(
                      hiddenpass ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text("Success"),
                        content: Text(
                          "Your account has been created successfully!",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AppContant(
                                    username: emailController.text,
                                  ),
                                ),
                              );
                            },
                            child: Text("Close"),
                          ),
                        ],
                      );
                    },
                  );
                }
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }

  toggledpassword() {
    hiddenpass = !hiddenpass;
    setState(() {});
  }

  toconfirm() {
    hidconf = !hidconf;
    setState(() {});
  }
}
