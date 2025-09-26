import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GenericContentScreen extends StatefulWidget {
  final String title;
  final String assetPath;
  final String keyName;

  const GenericContentScreen({
    Key? key,
    required this.title,
    required this.assetPath,
    required this.keyName,
  }) : super(key: key);

  @override
  State<GenericContentScreen> createState() => _GenericContentScreenState();
}

class _GenericContentScreenState extends State<GenericContentScreen> {
  List<String> items = [];

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  Future<void> loadItems() async {
    final String response = await rootBundle.loadString(widget.assetPath);
    final data = jsonDecode(response) as List;
    setState(() {
      items = data.map((e) => e[widget.keyName] as String).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: items.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      items[index],
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
