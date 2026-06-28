import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mindtrack/chatscreen.dart';
import 'package:mindtrack/faqpage.dart';
import 'package:mindtrack/loginscreen.dart';
import 'package:mindtrack/musictherapy.dart';
import 'package:mindtrack/privayscreen.dart';
import 'package:mindtrack/reportscreen.dart';
import 'package:mindtrack/selfcare.dart';
import 'package:mindtrack/sosscreen.dart';
import 'package:mindtrack/termsconditions.dart';
import 'package:mindtrack/theripistprofile.dart';
import 'package:mindtrack/userprofile.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  void _onItemTapped(int index) {
    setState(() {
        index;
    });
    if (index== 1) {
      // Index 1 corresponds to the "Therapist" tab
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Theripistprofile()), // Use the correct screen name
      );
    } if (index== 2) {
      // Index 1 corresponds to the "Therapist" tab
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SelfCareScreen()), // Use the correct screen name
      );
    } if(index==3){
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ReportScreen()), // Use the correct screen name
      );
    }


  }
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Color(0xFF0D1321),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "MindTrack",
          style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.bold),
        ),
        actions: [
          Align(
            alignment: Alignment.topRight,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => SoSScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: Colors.red, width: 2), // Set border color and width
                ),
              ),
              child: Icon(Icons.sos_outlined, color: Colors.red),
            ),
          ),
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.black87,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (BuildContext context) {
                  return Wrap(
                    children: [
                      ListTile(
                        leading: Icon(Icons.home, color: Colors.white),
                        title: Text('Home', style: TextStyle(color: Colors.white)),
                        onTap: () => Navigator.pop(context),
                      ),
                      ListTile(
                        leading: Icon(Icons.person, color: Colors.white),
                        title: Text('Profile', style: TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(context, MaterialPageRoute(builder: (context) => UserProfile()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.settings, color: Colors.white),
                        title: Text('Settings', style: TextStyle(color: Colors.white)),
                        onTap: () => Navigator.pop(context),
                      ),
                      ListTile(
                        leading: Icon(Icons.star_border, color: Colors.white),
                        title: Text('Feedback', style: TextStyle(color: Colors.white)),
                        onTap: () => Navigator.pop(context),
                      ),
                      ListTile(
                        leading: Icon(Icons.messenger_outline_rounded, color: Colors.white),
                        title: Text('FAQ', style: TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(context, MaterialPageRoute(builder: (context) => FAQPage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.lock, color: Colors.white),
                        title: Text('Privacy Policy', style: TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyScreen()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.file_present, color: Colors.white),
                        title: Text('Terms & Conditions', style: TextStyle(color: Colors.white)),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(context, MaterialPageRoute(builder: (context) => TermsAndConditionsPage()));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.logout, color: Colors.red),
                        title: Text('Logout', style: TextStyle(color: Colors.red)),
                        onTap: () async {
                          try {
                            await FirebaseAuth.instance.signOut();
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(builder: (context) => LoginScreen()),
                                  (route) => false,
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error logging out: ${e.toString()}'),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                "SELF-CARE",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildSelfCareItem(
                      "Talk",
                      Icons.chat,
                      Colors.blue,
                          () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ChatScreen()));
                      },
                    ),
                    // SizedBox(width: 16),
                    // _buildSelfCareItem(
                    //   "Pause",
                    //   Icons.pause_circle,
                    //   Colors.teal,
                    //       () {
                    //     print("Pause button pressed");
                    //   },
                    // ),
                    SizedBox(width: 16),
                    _buildSelfCareItem(
                      "Happiness",
                      Icons.wb_sunny,
                      Colors.yellow,
                          () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => MusicTherapyPage()));

                      },
                    ),
                    SizedBox(width: 16),
                    _buildSelfCareItem(
                      "Meditate",
                      Icons.spa,
                      Colors.purple,
                          () {
                        print("Meditate button pressed");
                      },
                    ),
                    SizedBox(width: 16),
                    _buildSelfCareItem(
                      "Exercise",
                      Icons.fitness_center,
                      Colors.orange,
                          () {
                        print("Exercise button pressed");
                      },
                    ),
                    SizedBox(width: 16),
                    _buildSelfCareItem(
                      "Manage Health",
                      Icons.health_and_safety,
                      Colors.cyan,
                          () {
                        print("Manage Health button pressed");
                      },
                    ),
                    SizedBox(width: 16),
                    _buildSelfCareItem(
                      "Remote Wellness",
                      Icons.self_improvement,
                      Colors.blueAccent,
                          () {
                        print("Remote Wellness button pressed");
                      },
                    ),
                    SizedBox(width: 16),
                    _buildSelfCareItem(
                      "More",
                      Icons.more_vert_rounded,
                      Colors.indigo,
                          () {
                        print("More button pressed");
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Today",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              SizedBox(height: 10),
              Card(
                color: Colors.black45,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  title: Text(
                    "Set up a routine",
                    style: TextStyle(color: Colors.white),
                  ),
                  trailing: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SelfCareScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: Text("START", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text(
                "MY THERAPIST",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Card(
                color: Colors.black45,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        radius: 40,
                        child: Icon(Icons.person, color: Colors.teal, size: 40),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Know about your health",
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(height: 5),
                          TextButton(
                            onPressed: () {},
                            child: Text("By Experts"),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Theripistprofile())
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text("Book Now"),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Card(
                color: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  leading: Icon(Icons.chat, color: Colors.white),
                  title: Text(
                    "Continue conversation from a few seconds ago",
                    style: TextStyle(color: Colors.white),
                  ),
                  trailing: Icon(Icons.arrow_forward, color: Colors.white),
                  onTap: (){

                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ChatScreen())
                      );

                  },
                ),
              ),
            ],
          ),
        ),

      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF0D1321),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,

        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person_2_sharp), label: "Therapist"),
          BottomNavigationBarItem(icon: Icon(Icons.self_improvement), label: "Self-care"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Journal"),
        ],
      ),
    );
  }

  Widget _buildSelfCareItem(String label, IconData icon, Color color, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed, // Define the onTap callback
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 28),
          ),
          SizedBox(height: 8), // Space between icon and text
          Text(label, style: TextStyle(fontSize: 14, color: color)),
        ],
      ),
    );
  }
}
