import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MiniStoryScreen extends StatefulWidget {
  @override
  _MiniStoryScreenState createState() => _MiniStoryScreenState();
}

class _MiniStoryScreenState extends State<MiniStoryScreen> {
  List<Map<String, dynamic>> stories = [];
  bool isLoading = true;
  String? errorMessage;
  int currentIndex = 0; // Track which story to show

  @override
  void initState() {
    super.initState();
    loadStories();
  }

  Future<void> loadStories() async {
    try {
      final String data = await rootBundle.loadString('assets/ministory.json');
      final List<dynamic> jsonResult = json.decode(data);

      final loadedStories = jsonResult
          .whereType<Map<String, dynamic>>()
          .toList();

      setState(() {
        stories = loadedStories;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load stories: $e";
        isLoading = false;
      });
    }
  }

  void nextStory() {
    if (currentIndex < stories.length - 1) {
      setState(() {
        currentIndex++;
      });
    }
  }

  void previousStory() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text("Mini Stories")),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage != null) {
      return Scaffold(
        appBar: AppBar(title: Text("Mini Stories")),
        body: Center(child: Text(errorMessage!)),
      );
    }

    if (stories.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Mini Stories")),
        body: Center(child: Text("No stories available.")),
      );
    }

    final story = stories[currentIndex];

    return Scaffold(
      appBar: AppBar(title: Text("Mini Stories")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              story['title'] ?? "No title",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              story['story'] ?? "No story",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 12),
            Text(
              "Moral: ${story['moral'] ?? "No moral"}",
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: const Color.fromARGB(255, 233, 43, 43)),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: currentIndex > 0 ? previousStory : null,
                  child: Text("Previous"),
                ),
                Text("${currentIndex + 1} / ${stories.length}"),
                ElevatedButton(
                  onPressed: currentIndex < stories.length - 1 ? nextStory : null,
                  child: Text("Next"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
