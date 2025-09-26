import 'package:flutter/material.dart';
import 'package:knowledge_builder/screens/thoughts_screen.dart';
import 'ministory_screen.dart';
import 'idioms_screen.dart';
import 'phrasal_verb_screen.dart';
import 'fun_fact_screen.dart';
import 'tongue_twisters_screen.dart';
import 'quotes_screen.dart';
import 'advanced_words_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Knowledge Builder'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const AdvancedWordsScreen()),
                  );
                },
                child: const Text('Advanced Words'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AdvancedWordsScreen()),
                  );
                },
                child: const Text('Quotes'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuotesScreen()),
                  );
                },
                child: const Text('Mini Story'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MiniStoryScreen()),
                  );
                },
                child: const Text('Fun Facts'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FunFactsScreen()),
                  );
                },
                child: const Text('Idioms'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const IdiomsScreen()),
                  );
                },
                child: const Text('Tongue Twisters'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TongueTwistersScreen()),
                  );
                },
                child: const Text('Thoughts'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ThoughtsScreen()),
                  );
                },
                child: const Text('Phrasal Verbs'),
              ),
              const SizedBox(height: 15),
              // ✅ Paraphrase Screen Button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PhrasalVerbsScreen()),
                  );
                },
                child: const Text('Paraphrases'),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/settings');
                },
                child: const Text('Settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
