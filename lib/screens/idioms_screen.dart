import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IdiomsScreen extends StatefulWidget {
  const IdiomsScreen({Key? key}) : super(key: key);

  @override
  State<IdiomsScreen> createState() => _IdiomsScreenState();
}

class _IdiomsScreenState extends State<IdiomsScreen> {
  List<Map<String, String>> idioms = [];

  @override
  void initState() {
    super.initState();
    loadIdioms();
  }

  Future<void> loadIdioms() async {
    try {
      final String response = await rootBundle.loadString('assets/idioms.json');
      final data = jsonDecode(response) as List;
      setState(() {
        idioms = data.map((e) => Map<String, String>.from(e)).toList();
      });
    } catch (e) {
      debugPrint("Error loading idioms: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Idioms')),
      body: idioms.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: idioms.length,
              itemBuilder: (context, index) {
                final idiom = idioms[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    title: Text(
                      idiom['idiom'] ?? '',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      idiom['meaning'] ?? '',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
