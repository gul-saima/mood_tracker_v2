import 'package:flutter/material.dart';
import 'mood_selection_screen.dart';

class MoodHistoryScreen extends StatelessWidget {
  const MoodHistoryScreen({super.key});

  Color _getMoodColor(String mood) {
    switch (mood) {
      case 'Happy':
        return Colors.blue;
      case 'Stressed':
        return Colors.orange;
      case 'Sad':
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood History')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Mood History (Current Session)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: moodHistory.isEmpty
                  ? const Center(
                child: Text('No mood entries yet.'),
              )
                  : ListView.builder(
                itemCount: moodHistory.length,
                itemBuilder: (context, index) {
                  String mood = moodHistory[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _getMoodColor(mood),
                    ),
                    title: Text('Entry ${index + 1}: $mood'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
