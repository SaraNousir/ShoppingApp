import 'package:easy_localization/easy_localization.dart';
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
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          tr("sign up"),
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
                    return tr("enter name");
                  }
                  return null;
                },
                decoration: InputDecoration(labelText: (tr("name"))),
              ),
            ),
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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                obscureText: hidconf,
                controller: passConfirm,
                validator: (value) {
                  if (value != null && value != passController.text) {
                    return tr("match pass");
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: (tr("conf pass")),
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
                        title: Text(tr("success")),
                        content: Text(tr("acc created")),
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
                            child: Text(tr("close")),
                          ),
                        ],
                      );
                    },
                  );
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

  toconfirm() {
    hidconf = !hidconf;
    setState(() {});
  }
}
