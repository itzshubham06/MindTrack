import 'package:flutter/material.dart';
import 'package:mindtrack/privayscreen.dart';

class TermsAndConditionsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Terms & Conditions")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Move buttons to the top
              _buildNavigationButtons(context, "terms"),
              SizedBox(height: 20), // Space after buttons

              Text(
                "Terms and Conditions",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "Welcome to the Mental Health Detection & Report Generator App. By using this app, you agree to the following terms and conditions:",
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 15),

              _buildSectionTitle("1. Medical Disclaimer"),
              _buildSectionText(
                  "This app is for informational purposes only and does not provide medical advice. It should not be used as a substitute for professional mental health diagnosis or treatment."
              ),

              _buildSectionTitle("2. User Data & Privacy"),
              _buildSectionText(
                  "We prioritize your privacy. Your data is securely stored and encrypted. We do not share your personal information with third parties without consent."
              ),

              _buildSectionTitle("3. Account & Usage"),
              _buildSectionText(
                  "Users may access the app without creating an account. However, some features may require registration. Users are responsible for maintaining the confidentiality of their accounts."
              ),

              _buildSectionTitle("4. Data Deletion"),
              _buildSectionText(
                  "You have the right to delete your data at any time from the app settings. Once deleted, data cannot be recovered."
              ),

              _buildSectionTitle("5. Limitation of Liability"),
              _buildSectionText(
                  "We are not responsible for any decisions made based on the app’s reports. Users should seek professional help if needed."
              ),

              _buildSectionTitle("6. Changes to Terms"),
              _buildSectionText(
                  "We reserve the right to update these Terms and Conditions at any time. Users will be notified of any changes."
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSectionText(String text) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: TextStyle(fontSize: 16),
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
