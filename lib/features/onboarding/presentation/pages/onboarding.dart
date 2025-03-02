import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/core/constants/storage_keys.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _buildBody(context),
    );
  }

  _processGuest(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(firstTimeKey, false);
    await prefs.setBool(isGuestKey, true);

    Navigator.pushNamedAndRemoveUntil(context, homeRoute, (route) => false);
  }

  _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/coffee-cup.png',
                  height: 400,
                  errorBuilder: (context, error, stackTrace) {
                    debugPrint("Image loading failed: $error");
                    return const Text("Image not found");
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            "Hello",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            child: Text(
              "Welcome to Coffee Start. Get energized!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 250,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A3AFF), // Purple
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  signInRoute,
                );
              },
              child: const Text(
                "Login",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: 250,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF4A3AFF)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  signUpRoute,
                );
              },
              child: const Text(
                "Sign Up",
                style: TextStyle(fontSize: 18, color: Color(0xFF4A3AFF)),
              ),
            ),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: 250,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF4A3AFF)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () => _processGuest(context),
              child: const Text(
                "Continue as a guest",
                style: TextStyle(fontSize: 18, color: Color(0xFF4A3AFF)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
