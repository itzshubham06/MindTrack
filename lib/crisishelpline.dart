import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CrisisHelplineScreen extends StatelessWidget {
  final List<Map<String, String>> helplines = [
    {"name": "Tele MANAS (24/7)", "number": "14416"},
    {"name": "iCall (Mon-Sat: 08:00 - 22:00)", "number": "9152987821"},
    {"name": "Vandrevala Foundation (24/7)", "number": "9999666555"},
    {"name": "Pratheeksha Kerala (10:00 - 18:00)", "number": "4842448830"},
    {"name": "Sneha Chennai (24/7)", "number": "4424640050"},
    {"name": "Maithri Kochi (Mon-Sun 10:00 - 19:00)", "number": "4842540530"},
    {"name": "Sahai Bangalore (Mon-Sat 10:00 - 20:00)", "number": "08025497777"},
  ];
  Future<void> openDialer(String phoneNumber) async {
    final Uri telUrl = Uri.parse("tel:$phoneNumber");

    if (await canLaunchUrl(telUrl)) {
      await launchUrl(telUrl);
    } else {
      print("Cannot launch number: $phoneNumber");
      throw 'Could not launch $phoneNumber';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Crisis Helplines"),
        backgroundColor: Colors.blueAccent,
      ),
      backgroundColor: Color(0xFF0D1321),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Professional Support",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                "Professionals or helplines I can contact during crisis in my location.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal[700],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListView.builder(
                  itemCount: helplines.length,
                  itemBuilder: (context, index) {
                    final helpline = helplines[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        helpline['name']!,
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      subtitle: Text(
                        helpline['number']!,
                        style: TextStyle(color: Colors.white70),
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.call, color: Colors.green),
                        onPressed: () => openDialer(helpline['number']!),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

