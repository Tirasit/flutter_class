import 'package:flutter/material.dart';
import 'package:flutter_application_2/history_screen.dart';
import 'package:flutter_application_2/mood.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Homepage(), debugShowCheckedModeBanner: false);
  }
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int checkin = 0;
  String moodtext = "";
  int? selectemoji;

  List<Mood> moods = [];

  void onEmojiTap(String emoji){
    setState(() {
      if (emoji == "😊") {
        moodtext = "You are doing great today!";
        selectemoji = 1;
      }
      if (emoji == "😑") {
        moodtext = "You are doing well today.";
        selectemoji = 2;
      }
      if (emoji == "😢") {
        moodtext = "You need to rest today.";
        selectemoji = 3;
      }
      checkin++;
      moods.add(Mood(emoji: emoji, note: moodtext, date: DateTime.now().toString()));
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Mood Picker"),
        backgroundColor: Colors.amber,
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (c) => HistoryScreen(moods)),);
          }, icon: Icon(Icons.history))
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Text(
              "How are you feeling?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => onEmojiTap("😊"),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: selectemoji==1?2:1,color: selectemoji==1?Colors.blue:Colors.black12),
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.all(10),
                    child: Text("😊", style: TextStyle(fontSize: 50)),
                  ),
                ),
                SizedBox(width: 24),

                GestureDetector(
                  onTap: () => onEmojiTap("😑"),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: selectemoji==2?2:1,color: selectemoji==2?Colors.blue:Colors.black12),
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.all(10),
                    child: Text("😑", style: TextStyle(fontSize: 50)),
                  ),
                ),
                SizedBox(width: 24),
                GestureDetector(
                  onTap: () => onEmojiTap("😢"),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: selectemoji==3?2:1,color: selectemoji==3?Colors.blue:Colors.black12),
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.all(10),
                    child: Text("😢", style: TextStyle(fontSize: 50)),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white70.withOpacity(0.9)),
              child: Text(
                "$moodtext",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Colors.blue[800],
                ),
              ),
            ),
            SizedBox(height: 20,), Text('check-in: $checkin ')
          ],
        ),
      ),
    );
  }
}
