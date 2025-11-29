import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';
import 'add_course_screen.dart';
import 'enrolled_screen.dart';

class CoursesScreen extends StatelessWidget {
  final auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Courses"),
        leading: IconButton(
          icon: Icon(Icons.home),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HomeScreen()),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await auth.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomeScreen()),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("My Courses"),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EnrolledScreen()),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Add Course"),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddCourseScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
