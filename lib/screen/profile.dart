import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Member Card with name + extra details + phone
  Widget memberCard({
    required String name,
    required String role,
    required String email,
    required String phone, // added phone number
    String? imagePath, // optional if you want image
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 4,
      child: ListTile(
        leading: imagePath != null
            ? Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        )
            : const CircleAvatar(
          backgroundColor: Color(0xFF6A85B6),
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              role,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 2),
            Text(
              email,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 2),
            Text(
              phone,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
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
        title: const Text("About Our Group"),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A85B6), Color(0xFFBAC8E0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // Group Image
              Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage("assets/group.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 15),

              const Text(
                "IT Jor (LTKN)",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                "Group Members",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),

              // Member Cards with phone numbers
              memberCard(
                name: "Chhorn Vouchleng",
                role: "Team Leader,Developer",
                email: "vouchleng@example.com",
                phone: "+855 96 512 9864",
                imagePath: "assets/Vouchleng.jpg",
              ),
              memberCard(
                name: "Khai Chantha",
                role: "Flutter Developer",
                email: "chantha@example.com",
                phone: "+855 96 823 2563",
                imagePath: "assets/chantha.jpg",
              ),
              memberCard(
                name: "Kong Kanhchana",
                role: "UI/UX Designer",
                email: "kanhchana@example.com",
                phone: "+855 71 235 2345",
                imagePath: "assets/Kanhchana.jpg",
              ),
              memberCard(
                name: "Tes Sreyneang",
                role: "Backend Developer",
                email: "sreyneang@example.com",
                phone: "+855 77 888 999",
                imagePath: "assets/Sreyneang.jpg",
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}