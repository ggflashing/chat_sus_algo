

import 'package:firebase_auth/firebase_auth.dart';

class AuthRemoveDataSource {
  final _auth = FirebaseAuth.instance;
  Stream<User?> userChanges() => _auth.userChanges();
  Stream<User?> idTokenChanges() => _auth.idTokenChanges();
  Future<void> signIn(String email, String password) {
    return _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
    );
  }

  Future<void> logout() => _auth.signOut();
  Future<void> forgotPassword(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  Future<Map<String,dynamic>?> getClaims() async {
    final token = await _auth.currentUser?.getIdTokenResult(true);
    return token?.claims;

  }


}