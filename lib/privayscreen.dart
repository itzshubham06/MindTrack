import 'package:flutter/material.dart';
import 'package:mindtrack/termsconditions.dart';

class PrivacyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Privacy Policy")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Move buttons to the top
              _buildNavigationButtons(context, "privacy"),
              SizedBox(height: 20), // Space after buttons

              Text(
                "Privacy Policy of this app...",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "1. Your personal data is securely stored and encrypted.\n"
                    "2. We do not sell or share your personal information.\n"
                    "3. You have full control over your data and can delete it at any time.\n"
                    "4. This app may collect anonymous data for research and improvements.",
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButtons(BuildContext context, String currentScreen) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () {
            if (currentScreen != "terms") {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => TermsAndConditionsPage()),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: currentScreen == "terms" ? Colors.lightBlueAccent : Colors.white,
          ),
          child: Text("Terms & Conditions"),
        ),
        SizedBox(width: 20),
        ElevatedButton(
          onPressed: () {
            if (currentScreen != "privacy") {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => PrivacyScreen()),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: currentScreen == "privacy" ? Colors.lightBlueAccent : Colors.white,
          ),
          child: Text("Privacy Policy"),
        ),
      ],
    );
  }
}
