import 'package:flutter/material.dart';
import 'submission_screen.dart';

// temporary in-memory storage
List<String> moodHistory = [];

class MoodSelectionScreen extends StatefulWidget {
  const MoodSelectionScreen({super.key});

  @override
  State<MoodSelectionScreen> createState() => _MoodSelectionScreenState();
}

class _MoodSelectionScreenState extends State<MoodSelectionScreen> {
  String? selectedMood;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mood Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'How are you feeling today?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                moodIcon('😢', 'Sad'),
                moodIcon('😊', 'Happy'),
                moodIcon('😣', 'Stressed'),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: selectedMood == null
                  ? null
                  : () {
                      moodHistory.add(selectedMood!);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SubmissionScreen(),
                        ),
                      );
                    },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  Widget moodIcon(String emoji, String mood) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMood = mood;
        });
      },
      child: Column(
        children: [
          Text(
            emoji,
            style: TextStyle(
              fontSize: 40,
              color: selectedMood == mood ? Colors.blue : Colors.black,
            ),
          ),
          Text(mood),
        ],
      ),
    );
  }
}
