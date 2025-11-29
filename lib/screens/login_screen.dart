import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'courses_screen.dart';

class LoginScreen extends StatelessWidget {
  final email = TextEditingController();
  final password = TextEditingController();
  final auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: password, obscureText: true, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("LOGIN"),
              onPressed: () async {
                try {
                  await auth.login(email.text.trim(), password.text.trim());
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
