import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class AddCourseScreen extends StatelessWidget {
  final service = FirestoreService();
  final courses = ["Human Security", "Mobile Computing"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Course")),
      body: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(courses[index]),
            trailing: Icon(Icons.add),
            onTap: () async {
              await service.addCourse(courses[index]);
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Added!")));
            },
          );
        },
      ),
    );
  }
}
