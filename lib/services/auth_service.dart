import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Kontrak autentikasi. Widget hanya mengenal kontrak ini, sehingga
/// widget test dapat memakai FakeAuthService tanpa Firebase.
abstract interface class AuthService {
  /// Mengirim email user setiap kali status login berubah (null = belum login).
  Stream<String?> authStateChanges();

  /// Email user yang sedang login, atau null.
  String? get currentEmail;

  Future<void> signIn(String email, String password);
  Future<void> register(String email, String password);
  Future<void> signOut();

  /// Latihan 1: mengirim email berisi tautan reset password.
  Future<void> sendPasswordReset(String email);
}

/// Error autentikasi dengan pesan yang siap ditampilkan kepada user.
class AuthException implements Exception {
  AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Implementasi AuthService dengan Firebase Authentication (email/password).
class FirebaseAuthService implements AuthService {
  FirebaseAuthService([FirebaseAuth? auth])
      : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  @override
  Stream<String?> authStateChanges() =>
      _auth.authStateChanges().map((user) => user?.email);

  @override
  String? get currentEmail => _auth.currentUser?.email;

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      var code = _codeOf(e);
      // Tambahan untuk Windows: SDK desktop hanya mengirim "An internal error
      // has occurred." saat email/password salah, tanpa kode dari server.
      if (code == 'unknown-error' &&
          !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.windows) {
        code = 'invalid-credential';
      }
      throw AuthException(messageFor(code));
    }
  }

  @override
  Future<void> register(String email, String password) async {
    try {
      // Setelah akun dibuat, Firebase otomatis menganggap user sudah login
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw AuthException(messageFor(_codeOf(e)));
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  // Latihan 1: try/catch yang sama seperti signIn
  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AuthException(messageFor(_codeOf(e)));
    }
  }

  /// Tambahan untuk Windows (bukan dari modul): Firebase Auth versi desktop
  /// mengirim kode 'unknown-error' untuk email/password salah. Kode asli dari
  /// server (misalnya INVALID_LOGIN_CREDENTIALS) hanya ada di e.message,
  /// jadi diterjemahkan dulu ke kode yang dikenal messageFor. Di Android
  /// e.code sudah benar sehingga langsung dikembalikan.
  static String _codeOf(FirebaseAuthException e) {
    debugPrint('FirebaseAuthException: ${e.code} | ${e.message}');
    if (e.code != 'unknown-error') return e.code;
    final message = (e.message ?? '').toUpperCase();
    const serverCodes = {
      'INVALID_LOGIN_CREDENTIALS': 'invalid-credential',
      'INVALID_CREDENTIAL': 'invalid-credential',
      'INVALID_PASSWORD': 'wrong-password',
      'EMAIL_NOT_FOUND': 'user-not-found',
      'USER_DISABLED': 'user-disabled',
      'EMAIL_EXISTS': 'email-already-in-use',
      'WEAK_PASSWORD': 'weak-password',
      'INVALID_EMAIL': 'invalid-email',
      'OPERATION_NOT_ALLOWED': 'operation-not-allowed',
      'TOO_MANY_ATTEMPTS': 'too-many-requests',
    };
    for (final entry in serverCodes.entries) {
      if (message.contains(entry.key)) return entry.value;
    }
    return e.code;
  }

  /// Kode error Firebase -> pesan untuk user.
  static String messageFor(String code) {
    return switch (code) {
      'invalid-email' => 'Format email tidak valid.',
      // Firebase versi baru menyamarkan "email tidak terdaftar" dan
      // "password salah" menjadi invalid-credential (lebih aman)
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' =>
        'Email atau password salah.',
      'user-disabled' => 'Akun ini dinonaktifkan.',
      'operation-not-allowed' =>
        'Login email/password belum diaktifkan di Firebase Console.',
      'email-already-in-use' => 'Email sudah terdaftar. Silakan masuk.',
      'weak-password' => 'Password terlalu lemah (minimal 6 karakter).',
      'too-many-requests' =>
        'Terlalu banyak percobaan. Coba lagi beberapa saat lagi.',
      'network-request-failed' => 'Tidak ada koneksi internet.',
      _ => 'Terjadi kesalahan ($code).',
    };
  }
}
