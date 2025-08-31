import 'package:easy_localization/easy_localization.dart';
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
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          tr("sign in"),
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
                    return tr("wrong email");
                  } else if (!value.contains("@")) {
                    return tr("wrong @");
                  }
                  return null;
                },
                decoration: InputDecoration(labelText: (tr("email"))),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                obscureText: hiddenpass,
                controller: passController,
                validator: (value) {
                  if (value != null && value.length < 6) {
                    return tr("wrong pass");
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: (tr("pass")),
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
                    content: Text(tr("succ login")),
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
              child: Text(tr("log in")),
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
