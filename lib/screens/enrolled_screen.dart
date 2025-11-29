import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class EnrolledScreen extends StatelessWidget {
  final service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Courses")),
      body: StreamBuilder(
        stream: service.getCourses(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return ListView(
            children: docs.map((doc) =>
                ListTile(title: Text(doc["course"]))).toList(),
          );
        },
      ),
    );
  }
}
