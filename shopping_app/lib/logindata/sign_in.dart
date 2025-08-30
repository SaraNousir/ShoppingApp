import 'package:flutter/material.dart';
import 'package:shopping_app/app_pages/app_conant.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool hiddenpass = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 207, 223),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 240, 145, 176),
        centerTitle: true,
        title: Text(
          "Sign In",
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
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  SnackBar snackbar = SnackBar(
                    content: Text("you are logged in successfully"),
                    duration: Duration(seconds: 2),
                    action: SnackBarAction(label: "Ok", onPressed: () {}),
                  );
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(snackbar).closed.then((_) {
                    Navigator.pushReplacement(
                      // ignore: use_build_context_synchronously
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AppContant(username: emailController.text),
                      ),
                    );
                  });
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
}
