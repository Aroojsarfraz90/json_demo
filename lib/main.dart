import 'dart:convert';
import 'package:flutter/material.dart';
import 'user_manual.dart';
import 'user_auto.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "JSON Demo",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const JsonDemoScreen(),
    );
  }
}

class JsonDemoScreen extends StatefulWidget {
  const JsonDemoScreen({super.key});

  @override
  State<JsonDemoScreen> createState() => _JsonDemoScreenState();
}

class _JsonDemoScreenState extends State<JsonDemoScreen> {
  String result = "Press a button to see output";

  final String jsonStr = '{"id":1,"name":"Arooj","email":"a@x.com"}';

  void _manualFromJson() {
    final map = jsonDecode(jsonStr) as Map<String, dynamic>;
    final manualUser = UserManual.fromJson(map);
    final msg = "Manual From JSON → ${manualUser.name} (${manualUser.email})";
    print(msg); // terminal me show karega
    setState(() => result = msg);
  }

  void _manualToJson() {
    final manualUser = UserManual(id: 2, name: "Sara", email: "sara@x.com");
    final map = manualUser.toJson();
    final msg = "Manual To JSON → ${jsonEncode(map)}";
    print(msg);
    setState(() => result = msg);
  }

  void _autoFromJson() {
    final map = jsonDecode(jsonStr) as Map<String, dynamic>;
    final autoUser = UserAuto.fromJson(map);
    final msg = "Auto From JSON → ${autoUser.name} (${autoUser.email})";
    print(msg);
    setState(() => result = msg);
  }

  void _autoToJson() {
    final autoUser = UserAuto(id: 3, name: "Ali", email: "ali@x.com");
    final map = autoUser.toJson();
    final msg = "Auto To JSON → ${jsonEncode(map)}";
    print(msg);
    setState(() => result = msg);
  }

  Widget _buildButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: const TextStyle(fontSize: 16),
      ),
      child: Text(text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("JSON Serialization Demo")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              result,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                _buildButton("Manual From JSON", _manualFromJson),
                _buildButton("Manual To JSON", _manualToJson),
                _buildButton("Auto From JSON", _autoFromJson),
                _buildButton("Auto To JSON", _autoToJson),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
