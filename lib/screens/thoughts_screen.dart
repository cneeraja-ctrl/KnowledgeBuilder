import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ThoughtsScreen extends StatefulWidget {
  const ThoughtsScreen({Key? key}) : super(key: key);

  @override
  State<ThoughtsScreen> createState() => _ThoughtsScreenState();
}

class _ThoughtsScreenState extends State<ThoughtsScreen> {
  List<Map<String, String>> thoughts = [];

  @override
  void initState() {
    super.initState();
    loadThoughts();
  }

  Future<void> loadThoughts() async {
    final String response = await rootBundle.loadString('assets/thoughts.json');
    final data = jsonDecode(response) as List;
    setState(() {
      thoughts = data.map((e) => Map<String, String>.from(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thoughts of the Day")),
      body: thoughts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: thoughts.length,
              itemBuilder: (context, index) {
                final thought = thoughts[index];
                return Card(
                  color: Colors.lightBlue.shade50,
                  margin: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          '"${thought['thought']}"',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 18,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Text(
                            "- ${thought['author'] ?? 'Unknown'}",
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
