import 'package:flutter/material.dart';
import 'profile.dart';
import 'led_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget menuButton(BuildContext context, String title, IconData icon, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Control App"),
        centerTitle: true,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          menuButton(context, "Profile", Icons.person, const ProfileScreen()),

          menuButton(context, "LED Control", Icons.lightbulb, const LedScreen()),

          // menuButton(context, "Robot Control", Icons.smart_toy, const LedScreen()),

        ],
      ),
    );
  }
}