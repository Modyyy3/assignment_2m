import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  Future<User?> register(String name, String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);

    await _db.collection("users").doc(result.user!.uid).set({
      "name": name,
      "email": email,
    });

    return result.user;
  }

  Future<User?> login(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    return result.user;
  }

  Future<void> logout() => _auth.signOut();

  Stream<User?> get userStream => _auth.authStateChanges();
}
