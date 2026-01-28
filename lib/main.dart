import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const MyHomePage(title: 'Lab N1'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Number of seconds passed
  int seconds = 0;

  // Controls whether the timer is running or stopped
  bool isRunning = false;

  // Dart timer object
  Timer? timer;

  // Starts or stops the timer
  void toggleTimer() {
    if (isRunning) {
      // Stop the timer
      timer?.cancel();
      timer = null;
    } else {
      // Start the timer and update every second
      timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {
          seconds++;
        });
      });
    }

    // Update button text and state
    setState(() {
      isRunning = !isRunning;
    });
  }

  // Clean up timer when widget is destroyed
  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      // Stack allows center content + bottom button
      body: Stack(
        children: [
          // CENTERED TIMER
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Timer:',
                  style: TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 10),
                Text(
                  '$seconds', 
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // BUTTON AT THE BOTTOM
          Positioned(
            
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: toggleTimer,
                child: Icon( isRunning ? Icons.stop_circle : Icons.play_circle,
                size: 50,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}