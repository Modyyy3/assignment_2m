import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'courses_screen.dart';

class RegisterScreen extends StatelessWidget {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: name, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: password, obscureText: true, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("REGISTER"),
              onPressed: () async {
                try {
                  await auth.register(
                      name.text.trim(),
                      email.text.trim(),
                      password.text.trim()
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => CoursesScreen()),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.toString())),
                  );
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
