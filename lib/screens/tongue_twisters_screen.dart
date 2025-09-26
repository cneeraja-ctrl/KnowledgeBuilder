import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TongueTwistersScreen extends StatefulWidget {
  const TongueTwistersScreen({Key? key}) : super(key: key);

  @override
  State<TongueTwistersScreen> createState() => _TongueTwistersScreenState();
}

class _TongueTwistersScreenState extends State<TongueTwistersScreen> {
  List<Map<String, String>> twisters = [];

  @override
  void initState() {
    super.initState();
    loadTwisters();
  }

  Future<void> loadTwisters() async {
    try {
      final String response =
          await rootBundle.loadString('assets/tongue_twisters.json');
      final data = jsonDecode(response) as List;
      setState(() {
        twisters = data.map((e) => Map<String, String>.from(e)).toList();
      });
    } catch (e) {
      debugPrint("Error loading tongue twisters: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tongue Twisters')),
      body: twisters.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: twisters.length,
              itemBuilder: (context, index) {
                final twister = twisters[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      twister['twister'] ?? '',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
