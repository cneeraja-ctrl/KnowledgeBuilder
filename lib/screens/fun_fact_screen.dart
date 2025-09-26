import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FunFactsScreen extends StatefulWidget {
  const FunFactsScreen({Key? key}) : super(key: key);

  @override
  State<FunFactsScreen> createState() => _FunFactsScreenState();
}

class _FunFactsScreenState extends State<FunFactsScreen> {
  List<String> _funFacts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFunFacts();
  }

  Future<void> loadFunFacts() async {
    try {
      final String response =
          await rootBundle.loadString('assets/fun_facts.json');
      final List<dynamic> data = json.decode(response);

      setState(() {
        _funFacts = data.map((item) => item.toString()).toList();
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading fun facts: $e');
      setState(() {
        _funFacts = [];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fun Facts'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _funFacts.isEmpty
              ? const Center(child: Text('No fun facts available.'))
              : ListView.builder(
                  itemCount: _funFacts.length,
                  itemBuilder: (context, index) {
                    final fact = _funFacts[index];
                    return Card(
                      margin:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          fact,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
