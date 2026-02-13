import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: CompletedScreen(),
    );
  }
}

class CompletedScreen extends StatelessWidget {
  const CompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          spacing: 4.0,
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 225, 255, 237),
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(32),
              child: Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 16, 255, 111),
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(16),
                child: Icon(
                  Icons.check,
                  size: 48,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              "Congratulations!!!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "Your order have been taken and is being attended to",
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            const SizedBox(height: 16.0),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: FilledButton(
                onPressed: () {},
                child: Text("Track Order"),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            TextButton(
              onPressed: () {},
              child: Text("Continue Shopping"),
              style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(8),
                ),
                foregroundColor: Colors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
