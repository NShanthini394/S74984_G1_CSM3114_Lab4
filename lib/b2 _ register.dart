import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: RegisterPage(),
  ));
}
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}
class _RegisterPageState extends State<RegisterPage> {
final formKey = GlobalKey<FormState>();
final TextEditingController matricController = TextEditingController();
@override
void dispose() {
  matricController.dispose();
  super.dispose();
}
@override
Widget build(BuildContext context) {
  return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: Column(
              children: [
              TextFormField(
              controller: matricController,
              decoration: const InputDecoration(
                labelText: 'Matric No.'
                ,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your matric number';
                }
                if (value.length < 6) {
                  return 'Matric No. must have at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Registered: ${matricController.text}')),
                      );
                      }
                      },
              child: const Text('Submit'),
            ),
              ],
            ),
          ),
      ),
  );
}
}