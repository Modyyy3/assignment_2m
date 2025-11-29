import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;
  final _uid = FirebaseAuth.instance.currentUser!.uid;

  Future<void> addCourse(String course) async {
    await _db.collection("courses").add({
      "course": course,
      "uid": _uid,
    });
  }

  Stream<QuerySnapshot> getCourses() {
    return _db
        .collection("courses")
        .where("uid", isEqualTo: _uid)
        .snapshots();
  }
}
