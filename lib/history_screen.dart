import 'package:flutter/material.dart';
import 'package:flutter_application_2/mood.dart';

class HistoryScreen extends StatelessWidget {
  final List<Mood> moods;
  const HistoryScreen(this.moods);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("History")),
      body: moods.isEmpty ? Center(child: Text("No check-ins yet.")): ListView.builder(
        itemCount: moods.length,
        itemBuilder: (context, i) {
          final mood = moods[i];
          return ListTile(
            leading: Text(mood.emoji),
            title: Text(mood.note),
            subtitle: Text(mood.date),
          );
        },
      ),
    );
  }
}
