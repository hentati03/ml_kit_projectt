import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign up with email and password
  Future<String?> signUp(String email, String password, String name) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      await result.user?.updateDisplayName(name);
      notifyListeners();
      return null; // Success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'The password is too weak.';
      } else if (e.code == 'email-already-in-use') {
        return 'An account already exists for this email.';
      }
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // Sign in with email and password
  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      notifyListeners();
      return null; // Success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No user found with this email.';
      } else if (e.code == 'wrong-password') {
        return 'Wrong password.';
      }
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // Sign in with Google
  Future<String?> signInWithGoogle() async {
    try {
      // Sign out from previous Google account first to allow account selection
      await _googleSignIn.signOut();
      
      // Trigger the Google Sign-In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        return 'Sign in cancelled';
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      await _auth.signInWithCredential(credential);
      notifyListeners();
      return null; // Success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        return 'An account already exists with this email using a different sign-in method.';
      } else if (e.code == 'invalid-credential') {
        return 'Invalid credentials. Please try again.';
      } else if (e.code == 'operation-not-allowed') {
        return 'Google Sign-In is not enabled. Please contact support.';
      } else if (e.code == 'user-disabled') {
        return 'This account has been disabled.';
      }
      return 'Error: ${e.message ?? e.code}';
    } catch (e) {
      // Check for common Google Sign-In errors
      String errorMsg = e.toString();
      if (errorMsg.contains('DEVELOPER_ERROR') || errorMsg.contains('10')) {
        return 'Configuration error: SHA-1 fingerprint not configured in Firebase Console. Please add your SHA-1 key.';
      } else if (errorMsg.contains('network')) {
        return 'Network error. Please check your internet connection.';
      } else if (errorMsg.contains('sign_in_canceled')) {
        return 'Sign in cancelled';
      } else if (errorMsg.contains('sign_in_failed')) {
        return 'Sign in failed. Please try again.';
      }
      return 'Error: $errorMsg';
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      // Sign out from Google if signed in with Google
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }
      // Sign out from Firebase
      await _auth.signOut();
      notifyListeners();
    } catch (e) {
      print('Error signing out: $e');
      // Even if there's an error, try to sign out from Firebase
      await _auth.signOut();
      notifyListeners();
      rethrow;
    }
  }

  // Reset password
  Future<String?> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return null;
    } catch (e) {
      return e.toString();
    }
  }
}