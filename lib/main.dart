import 'package:flutter/material.dart';

// Import your screen files
import 'screens/ministory_screen.dart';
import 'screens/advanced_words_screen.dart';
import 'screens/grammar_tips_screen.dart';
import 'screens/homophones_screen.dart';
import 'screens/phrasal_verb_screen.dart';
import 'screens/quotes_screen.dart';
import 'screens/thoughts_Screen.dart';
import 'screens/tongue_twisters_screen.dart';
import 'screens/fun_fact_screen.dart';
import 'screens/idioms_screen.dart';

void main() {
  runApp(const KnowledgeBuilderApp());
}

class KnowledgeBuilderApp extends StatelessWidget {
  const KnowledgeBuilderApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Knowledge Builder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screens = [
      {'label': 'Ministory', 'screen': MiniStoryScreen(), 'color': Colors.red, 'icon': Icons.menu_book},
      {'label': 'Advanced Words', 'screen': const AdvancedWordsScreen(), 'color': Colors.green, 'icon': Icons.language},
      {'label': 'Fun Fact', 'screen': const FunFactsScreen(), 'color': Colors.orange, 'icon': Icons.emoji_objects},
      {'label': 'Grammar Tips', 'screen': const GrammarTipsScreen(), 'color': Colors.purple, 'icon': Icons.text_snippet},
      {'label': 'Idioms', 'screen': const IdiomsScreen(), 'color': Colors.teal, 'icon': Icons.chat},
      {'label': 'Homophones', 'screen': const HomophonesScreen(), 'color': Colors.cyan, 'icon': Icons.volume_up},
      {'label': 'Phrasal Verb', 'screen': const PhrasalVerbsScreen(), 'color': Colors.pink, 'icon': Icons.repeat},
      {'label': 'Quotes', 'screen': const QuotesScreen(), 'color': Colors.indigo, 'icon': Icons.format_quote},
      {'label': 'Thoughts', 'screen': const ThoughtsScreen(), 'color': Colors.amber, 'icon': Icons.lightbulb},
      {'label': 'Tongue Twister', 'screen': const TongueTwistersScreen(), 'color': Colors.brown, 'icon': Icons.record_voice_over},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Knowledge Builder')),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GridView.builder(
          itemCount: screens.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // fewer columns to make buttons bigger
            mainAxisSpacing:  7,
            crossAxisSpacing: 7,
            childAspectRatio: 1.4, // taller buttons
          ),
          itemBuilder: (context, index) {
            final screen = screens[index];
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: screen['color'] as Color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(16),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => screen['screen'] as Widget),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(screen['icon'] as IconData, size: 40, color: Colors.white),
                  const SizedBox(height: 10),
                  Text(
                    screen['label'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15, // bigger text
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
