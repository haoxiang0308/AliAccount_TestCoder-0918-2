import 'package:flutter/material.dart';

class GreetingWidget extends StatelessWidget {
  final String greetingMessage;

  const GreetingWidget({super.key, this.greetingMessage = 'Hello, Flutter World!'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Greeting App'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.waving_hand,
              size: 100,
              color: Colors.amber,
            ),
            const SizedBox(height: 20),
            Text(
              greetingMessage,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Welcome! The time is ${DateTime.now()}'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Show Time'),
            ),
          ],
        ),
      ),
    );
  }
}