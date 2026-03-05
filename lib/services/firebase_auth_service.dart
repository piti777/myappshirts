import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user
  static User? get currentUser => _auth.currentUser;

  //get current user stream
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign up with email and password
  static Future<AuthResult> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      await result.user!.updateDisplayName(name);
      await result.user!.reload();

      // create user document in Firestore and wait for completion
      if (result.user != null) {
        final firestoreSuccess = await FirebaseAuthService.createUserDocument(
          uid: result.user!.uid,
          email: email,
          name: name,
        );

        if (firestoreSuccess) {
          // If firestore creation fails, we still return success for auth
          // but log the error (user can still use the app)
          print('Warning: Failed to create user document in Firestore');
        }
      }

      return AuthResult(
        success: true,
        user: result.user,
        message: 'สร้างบัญชีสำเร็จแล้ว',
      );
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, message: _getErrorMessage(e.code));
    } catch (e) {
      return AuthResult(
        success: false,
        message: 'An unexpected error occurred. Please try again .',
      );
    }
  }

  // Sign in with email and password
  static Future<AuthResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return AuthResult(
        success: true,
        message: 'เข้าสู่ระบบสำเร็จแล้ว',
        user: result.user,
      );
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, message: _getErrorMessage(e.code));
    } catch (e) {
      return AuthResult(
        success: false,
        message: 'An unexpected error occurred. Please try again.',
      );
    }
  }

  // send password reset email
  static Future<AuthResult> sendPasswordResetEmail({
    required String email,
  }) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return AuthResult(
        success: true,
        message: 'ส่งอีเมลรีเซ็ตรหัสผ่านสำเร็จแล้ว',
      );
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, message: _getErrorMessage(e.code));
    } catch (e) {
      return AuthResult(
        success: false,
        message: 'เกิดข้อผิดพลาดที่ไม่คาดคิด โปรดลองใหม่อีกครั้ง.',
      );
    }
  }

  // Sign out
  static Future<AuthResult> singOut() async {
    try {
      await _auth.signOut();
      return AuthResult(success: true, message: 'ออกจากระบบสำเร็จแล้ว');
    } catch (e) {
      return AuthResult(
        success: false,
        message: 'ไม่สามารถออกจากระบบได้ โปรดลองอีกครั้ง',
      );
    }
  }

  // check if user is signed in
  static bool get isSingedIn => _auth.currentUser != null;

  //Get user email
  static String? get userEmail => _auth.currentUser?.email;

  //Get user display name
  static String? get userDisplayName => _auth.currentUser?.displayName;

  // Get user ID
  static String? get userId => _auth.currentUser?.uid;

  // helper method to get user-friendly error messages
  static String _getErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return 'No user found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'An account already exists with this email address.';
      case 'weak-password':
        return 'Password is too weak. Please choose a stronger password.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'Email/password sign-in is not enabled.';
      case 'invalid-credential':
        return 'Invalid email or password. Please check your credentials.';
      default:
        return 'An error occurred. Please try again.';
    }
  }

  static Future<dynamic> createUserDocument({
    required String uid,
    required String email,
    required String name,
  }) async {}

  static Future<dynamic> getUserDocument(String uid) async {}

  static Future<dynamic> updateUserPreferences({
    required String uid,
    required Map<String, dynamic> preferences,
  }) async {}

  static Future<dynamic> updateUserProfile({
    required String uid,
    String? name,
    String? phoneNumber,
    String? dateOfBirth,
    String? gender,
    String? profileImageUrl,
  }) async {}

  static Future<dynamic> addUserAddress({
    required String uid,
    required Map<String, dynamic> address,
  }) async {}
}

class AuthResult {
  final bool success;
  final User? user;
  final String? message;

  AuthResult({required this.success, this.user, this.message});
}
