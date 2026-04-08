import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authServiceProvider = Provider((ref) => AuthService());
final authStateProvider = StreamProvider((ref) => ref.watch(authServiceProvider).authStateChanges);

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential> signInAnonymously() async {
    try {
      return await _auth.signInAnonymously();
    } catch (e) {
      throw Exception('Lỗi đăng nhập ẩn danh: \$e');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
