import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GrammarTipsScreen extends StatefulWidget {
  const GrammarTipsScreen({Key? key}) : super(key: key);

  @override
  State<GrammarTipsScreen> createState() => _GrammarTipsScreenState();
}

class _GrammarTipsScreenState extends State<GrammarTipsScreen> {
  List<String> _tips = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTips();
  }

  Future<void> loadTips() async {
    try {
      final String response =
          await rootBundle.loadString('assets/grammar_tips.json');
      final List<dynamic> data = json.decode(response);

      // Ensure each item is a string
      setState(() {
        _tips = data.map((item) => item.toString()).toList();
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading grammar tips: $e');
      setState(() {
        _tips = [];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grammar Tips'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _tips.isEmpty
              ? const Center(child: Text('No grammar tips available.'))
              : ListView.builder(
                  itemCount: _tips.length,
                  itemBuilder: (context, index) {
                    final tip = _tips[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          tip,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
