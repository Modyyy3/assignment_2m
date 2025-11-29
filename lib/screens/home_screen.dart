import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome", style: TextStyle(fontSize: 28)),
            SizedBox(height: 30),
            ElevatedButton(
              child: Text("Login"),
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => LoginScreen())),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              child: Text("Register"),
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => RegisterScreen())),
            ),
          ],
        ),
      ),
    );
  }
}
