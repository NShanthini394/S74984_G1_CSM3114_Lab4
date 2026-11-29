import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: GreetPage()),
  );
}

class GreetPage extends StatefulWidget {
  const GreetPage({super.key});
  @override
  State<GreetPage> createState() => _GreetPageState();
}

class _GreetPageState extends State<GreetPage> {
  final TextEditingController nameController = TextEditingController();
  String message = '';
  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Greeting')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Your name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  message = 'Hello, ${nameController.text}!';
                });
              },
              child: const Text('Greet'),
            ),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}
