import 'package:cloud_firestore/cloud_firestore.dart';

class Course {
  final String id;
  final String title;
  final String description;
  final String instructorUid;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.instructorUid,
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'instructorUid': instructorUid,
        'createdAt': FieldValue.serverTimestamp(),
      };

  factory Course.fromMap(String id, Map<String, dynamic> map) => Course(
        id: id,
        title: map['title'],
        description: map['description'],
        instructorUid: map['instructorUid'],
      );
}
