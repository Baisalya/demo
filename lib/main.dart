import 'package:flutter/material.dart';

void main() {
  runApp(const MyFirstApp());
}

class MyFirstApp extends StatelessWidget {
  const MyFirstApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My First Flutter App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int stars = 0;
  String mood = '😊 Happy';

  void addStar() {
    setState(() {
      stars++;
    });
  }

  void changeMood() {
    setState(() {
      if (mood == '😊 Happy') {
        mood = '🔥 Excited';
      } else if (mood == '🔥 Excited') {
        mood = '😎 Cool';
      } else {
        mood = '😊 Happy';
      }
    });
  }

  void showMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Great job! You built your first Flutter app 🎉'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent.shade200,

      appBar: AppBar(
        title: const Text('My First App'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.person,
                      size: 55,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Hello Student!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Welcome to Flutter 🚀',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    'Mood: $mood',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    'Stars Collected: $stars ⭐',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: addStar,
                        icon: const Icon(Icons.star),
                        label: const Text('Add Star'),
                      ),

                      const SizedBox(width: 12),

                      ElevatedButton.icon(
                        onPressed: changeMood,
                        icon: const Icon(Icons.emoji_emotions),
                        label: const Text('Mood'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  OutlinedButton.icon(
                    onPressed: showMessage,
                    icon: const Icon(Icons.celebration),
                    label: const Text('Celebrate'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}