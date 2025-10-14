import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthRepository extends ChangeNotifier implements AuthRepository {
  @override
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Stream<User?> authStateChanged() {
    return FirebaseAuth.instance.authStateChanges();
  }

  @override
  Future<void> signOut() async {
    if (FirebaseAuth.instance.currentUser != null) {
      if (FirebaseAuth.instance.currentUser!.isAnonymous) {
        await FirebaseAuth.instance.currentUser!.delete();
      }
      await FirebaseAuth.instance.signOut();
    }
  }

  @override
  Future<void> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<String?> getCurrentUserId() async {
    if (FirebaseAuth.instance.currentUser != null) {
      return FirebaseAuth.instance.currentUser!.uid;
    }
    return null;
  }
}
