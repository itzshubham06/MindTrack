import 'dart:async';
import 'package:flutter/material.dart';
import 'loginscreen.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dashboardscreen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindTrack',
      debugShowCheckedModeBanner: false, // Disable the debug banner
      theme: ThemeData(
        primarySwatch: MaterialColor(
          0xFF07f3de,
          <int, Color>{
            50: Color(0xff07d0f3),
            100: Color(0xFF07f3de),
            200: Color(0xFF07f3de),
            300: Color(0xFF07f3de),
            400: Color(0xFF07f3de),
            500: Color(0xFF07f3de),
            600: Color(0xFF07f3de),
            700: Color(0xFF07f3de),
            800: Color(0xFF07f3de),
            900: Color(0xFF07f3de),
          },
        ),
      ),
      // Set SplashScreen as the initial screen
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    final FirebaseAuth _auth = FirebaseAuth.instance;

    // Delay for 2 seconds before navigating
    Timer(Duration(seconds: 2), () {
      final User? user = _auth.currentUser; // Check current user
      if (user == null) {
        // If user is not logged in, navigate to Login
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        // If user is logged in, navigate to Home
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => DashboardScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Background color
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // MindTrack logo (optional, uncomment and add image if you want)
            // Image.asset('lib/images/healthcure_logo.png', height: 120),
            SizedBox(height: 20),
            // App name text
            Text(
              "MindTrack",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            // Tagline text
            Text(
              "Your Personal Health Assistant",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 30),
            // Loading indicator
            CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
          ],
        ),
      ),
    );
  }
}
