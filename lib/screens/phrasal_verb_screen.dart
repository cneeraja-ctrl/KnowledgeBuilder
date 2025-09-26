import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PhrasalVerbsScreen extends StatefulWidget {
  const PhrasalVerbsScreen({Key? key}) : super(key: key);

  @override
  State<PhrasalVerbsScreen> createState() => _PhrasalVerbsScreenState();
}

class _PhrasalVerbsScreenState extends State<PhrasalVerbsScreen> {
  List<Map<String, String>> phrasalVerbs = [];

  @override
  void initState() {
    super.initState();
    loadPhrasalVerbs();
  }

  Future<void> loadPhrasalVerbs() async {
    try {
      final String response =
          await rootBundle.loadString('assets/phrasal_verbs.json');
      final data = jsonDecode(response) as List;
      setState(() {
        phrasalVerbs =
            data.map((e) => Map<String, String>.from(e)).toList();
      });
    } catch (e) {
      debugPrint("Error loading phrasal verbs: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Phrasal Verbs')),
      body: phrasalVerbs.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: phrasalVerbs.length,
              itemBuilder: (context, index) {
                final verb = phrasalVerbs[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 3,
                  child: ListTile(
                    title: Text(
                      verb['phrasalVerb'] ?? '',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      verb['meaning'] ?? '',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
