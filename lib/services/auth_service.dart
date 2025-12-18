import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser {
    // IS: User authentication state unknown
    // FS: Returns currently logged-in Firebase user (or null)

    return _auth.currentUser;
  }

  Future<User?> login(String email, String password) async {
    // IS: User not authenticated
    // FS: User authenticated and Firebase user object returned

    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential.user;
  }

  Future<User?> register(String email, String password) async {
    // IS: User account does not exist
    // FS: New Firebase user created and returned

    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential.user;
  }

  Future<void> logout() async {
    // IS: User currently logged in
    // FS: User logged out and Firebase auth state cleared

    await _auth.signOut();
  }
}
