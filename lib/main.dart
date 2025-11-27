import 'package:flutter/material.dart';
import 'animation.dart';
import 'log in or sign up.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(),
    );
  }
}

class Homepage extends StatefulWidget {
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool showFingerprint = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        showFingerprint = true;
      });
    });
  }

  void navigateToNextScreen() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => FitbuddyApp()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF001F0E), // Deep dark green
              Color(0xFF007F3F), // Rich green
              Color(0xFF00FF88), // Bright neon green
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(flex: 3),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Image.asset(
                  'assets/images/fitbuddy_logo.png',
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),

              Spacer(flex: 2),
              AnimatedOpacity(
                opacity: showFingerprint ? 1.0 : 0.0,
                duration: Duration(seconds: 1),
                child: GestureDetector(
                  onTap: navigateToNextScreen,
                  child: Column(
                    children: [
                      Icon(
                        Icons.fingerprint,
                        size: 50,
                        color: Colors.white70,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Tap to continue',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
