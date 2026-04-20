import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> login(String email, String senha) async {
    try {
      final user = await _auth.signInWithEmailAndPassword(
        email: email,
        password: senha,
      );
      return user.user;
    } catch (e) {
      print("LOGIN ERROR: $e");
      return null;
    }
  }

  Future<User?> register(String email, String senha) async {
    try {
      final user = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: senha,
      );
      return user.user;
    } catch (e) {
      print("REGISTER ERROR: $e");
      return null;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}