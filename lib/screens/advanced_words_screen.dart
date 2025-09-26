import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AdvancedWordsScreen extends StatefulWidget {
  const AdvancedWordsScreen({Key? key}) : super(key: key);

  @override
  State<AdvancedWordsScreen> createState() => _AdvancedWordsScreenState();
}

class _AdvancedWordsScreenState extends State<AdvancedWordsScreen> {
  List<Map<String, String>> words = [];

  @override
  void initState() {
    super.initState();
    loadWords();
  }

  Future<void> loadWords() async {
    final String response = await rootBundle.loadString('assets/words.json');
    final data = jsonDecode(response) as List;
    setState(() {
      words = data.map((e) => Map<String, String>.from(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Advanced Words')),
      body: words.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: words.length,
              itemBuilder: (context, index) {
                final word = words[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(word['word']!,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text('Definition: ${word['definition']}',
                            style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 4),
                        Text('Example: ${word['example']}',
                            style: const TextStyle(
                                fontSize: 16, fontStyle: FontStyle.italic)),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
