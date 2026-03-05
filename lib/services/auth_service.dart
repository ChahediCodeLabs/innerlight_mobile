import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Validate email format
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(email);
  }

  /// Validate password strength (minimum 6 characters)
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  /// Validate display name (non-empty, at least 2 characters)
  static bool isValidDisplayName(String name) {
    return name.trim().length >= 2;
  }

  /// Sign in with email and password
  Future<UserCredential> signInWithEmailAndPassword(String email, String password) async {
    try {
      if (!isValidEmail(email)) {
        throw Exception('Invalid email format');
      }
      if (!isValidPassword(password)) {
        throw Exception('Password must be at least 6 characters');
      }
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      throw Exception('Failed to sign in: $e');
    }
  }

  /// Sign up with email, password, and display name
  Future<UserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String confirmPassword,
    required String displayName,
  }) async {
    try {
      // Validate inputs
      if (!isValidEmail(email)) {
        throw Exception('Invalid email format');
      }
      if (!isValidPassword(password)) {
        throw Exception('Password must be at least 6 characters');
      }
      if (password != confirmPassword) {
        throw Exception('Passwords do not match');
      }
      if (!isValidDisplayName(displayName)) {
        throw Exception('Display name must be at least 2 characters');
      }

      // Create user account
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      await userCredential.user?.updateDisplayName(displayName);
      await userCredential.user?.reload();

      return userCredential;
    } catch (e) {
      throw Exception('Failed to sign up: $e');
    }
  }

  /// Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User cancelled the sign-in
        return null;
      }

      // Obtain the auth details from the user
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      final userCredential = await _auth.signInWithCredential(credential);

      // Update display name if not already set
      if (userCredential.user?.displayName == null || userCredential.user!.displayName!.isEmpty) {
        await userCredential.user?.updateDisplayName(googleUser.displayName ?? 'User');
        await userCredential.user?.reload();
      }

      return userCredential;
    } catch (e) {
      throw Exception('Failed to sign in with Google: $e');
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.signOut();
    } catch (e) {
      throw Exception('Failed to sign out: $e');
    }
  }

  /// Check if user is signed in
  bool get isSignedIn => _auth.currentUser != null;

  /// Get current user's display name
  String? get currentUserDisplayName => _auth.currentUser?.displayName;

  /// Get current user's email
  String? get currentUserEmail => _auth.currentUser?.email;
}
