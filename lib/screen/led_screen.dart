import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
    print("Firebase Connected ✔");
  } catch (e) {
    print("Firebase ERROR: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LedScreen(), // ✅ CHANGED HERE
    );
  }
}

class LedScreen extends StatefulWidget {
  const LedScreen({super.key});

  @override
  State<LedScreen> createState() => _LedScreenState();
}

class _LedScreenState extends State<LedScreen> {
  final DatabaseReference db = FirebaseDatabase.instance.ref("smart_home");

  List<bool> led = [false, false, false, false];
  String status = "Connecting...";

  @override
  void initState() {
    super.initState();

    db.onValue.listen((event) {
      final value = event.snapshot.value;

      print("Firebase Data: $value");

      if (value == null) {
        setState(() {
          status = "No Data Found";
        });
        return;
      }

      try {
        final data = Map<String, dynamic>.from(value as Map);

        setState(() {
          led[0] = data["led1"] == true;
          led[1] = data["led2"] == true;
          led[2] = data["led3"] == true;
          led[3] = data["led4"] == true;
          status = "Connected ✔";
        });
      } catch (e) {
        setState(() {
          status = "Error reading data ❌";
        });
        print("Parse error: $e");
      }
    });
  }

  void toggle(int i) {
    db.child("led${i + 1}").set(!led[i]);
  }

  void allOn() {
    for (int i = 0; i < 4; i++) {
      db.child("led${i + 1}").set(true);
    }
  }

  void allOff() {
    for (int i = 0; i < 4; i++) {
      db.child("led${i + 1}").set(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F1A),

      appBar: AppBar(title: const Text("ESP32 Smart Home")),

      body: Column(
        children: [
          const SizedBox(height: 10),

          Text(status, style: const TextStyle(color: Colors.white)),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: allOn, child: const Text("ALL ON")),
              ElevatedButton(onPressed: allOff, child: const Text("ALL OFF")),
            ],
          ),

          const SizedBox(height: 10),

          Expanded(
            child: GridView.builder(
              itemCount: 4,
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, i) {
                return GestureDetector(
                  onTap: () => toggle(i),
                  child: Card(
                    color: led[i] ? Colors.green : Colors.grey,
                    child: Center(
                      child: Text(
                        led[i] ? "ON" : "OFF",
                        style: const TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
