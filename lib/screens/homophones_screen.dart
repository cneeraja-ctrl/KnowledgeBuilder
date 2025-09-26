import 'package:flutter/material.dart';

class HomophonesScreen extends StatelessWidget {
  const HomophonesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example content for Homophones
    final List<Map<String, String>> homophonesList = [
      {'word1': 'Pair', 'word2': 'Pear', 'meaning': 'Two similar sounding words'},
      {'word1': 'Flour', 'word2': 'Flower', 'meaning': 'Powder used in baking vs. plant'},
      {'word1': 'Sea', 'word2': 'See', 'meaning': 'Large water body vs. vision'},
      {'word1': 'Right', 'word2': 'Write', 'meaning': 'Correct vs. write letters'},
      {'word1': 'Sun', 'word2': 'Son', 'meaning': 'Star vs. male child'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Homophones'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: homophonesList.length,
        itemBuilder: (context, index) {
          final homophone = homophonesList[index];
          return Card(
            color: Colors.deepOrange[100],
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(
                '${homophone['word1']} - ${homophone['word2']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(homophone['meaning']!),
              leading: const Icon(Icons.volume_up),
            ),
          );
        },
      ),
    );
  }
}
