import 'package:flutter/material.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "StyleHub",
          style: TextStyle(color: const Color.fromARGB(255, 253, 218, 250)),
        ),
      ),
      body: ListView(
        children: [
          Center(
            child: Hero(
              tag: "PrivacyIcon",
              child: Icon(
                Icons.privacy_tip_outlined,
                size: 170,
                color: const Color.fromARGB(255, 196, 143, 190),
              ),
            ),
          ),

          SizedBox(height: 9),
          Center(
            child: Text(
              "Privacy Policy",
              style: TextStyle(
                color: const Color.fromRGBO(123, 72, 133, 1),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "At StyleHub, we respect your privacy and are committed to protecting your personal information. "
              "This Privacy Policy explains how we collect, use, and safeguard your data when you use our app.",
              style: TextStyle(fontSize: 16),
            ),
          ),

          SizedBox(height: 16),
          Center(
            child: Text(
              "1. Information We Collect",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "We may collect information such as your name, email address, phone number, and order history to provide you with better service.",
              style: TextStyle(fontSize: 16),
            ),
          ),

          SizedBox(height: 16),
          Center(
            child: Text(
              "2. How We Use Your Information",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Your data helps us improve our services, personalize your shopping experience, and keep you updated with offers.",
              style: TextStyle(fontSize: 16),
            ),
          ),

          SizedBox(height: 16),
          Center(
            child: Text(
              "3. Data Protection",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "We implement security measures to protect your data. We never sell or share your personal information with third parties.",
              style: TextStyle(fontSize: 16),
            ),
          ),

          SizedBox(height: 16),
          Center(
            child: Text(
              "4. Contact Us",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "If you have any questions about our privacy practices, please contact us at 'Contact Us' page or via email StyleHub@gmail.com.",
              style: TextStyle(fontSize: 16),
            ),
          ),

          SizedBox(height: 50),
        ],
      ),
    );
  }
}
