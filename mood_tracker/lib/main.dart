import 'package:flutter/material.dart';
import 'screens/mood_selection_screen.dart';

void main() {
  runApp(const MoodTrackerApp());
}

class MoodTrackerApp extends StatelessWidget {
  const MoodTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood Tracker',
      //theme: ThemeData(primarySwatch: Colors.teal),
      home: const MoodSelectionScreen(),
    );
  }
}
