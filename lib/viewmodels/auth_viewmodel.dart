import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/firebase_service.dart';

// INTERVIEW NOTE: ViewModel in MVVM architecture
// Extends ChangeNotifier for Provider state management
// Separates business logic from UI (View)

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

class AuthViewModel extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  // Private state variables (Encapsulation)
  AuthStatus _status = AuthStatus.initial;
  UserModel? _currentUser;
  String? _errorMessage;
  bool _isLoading = false;

  // Public getters (Read-only access)
  AuthStatus get status => _status;
  UserModel? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  // INTERVIEW NOTE: Constructor initializes auth state listener
  // Demonstrates reactive programming with streams
  AuthViewModel() {
    _initializeAuthState();
  }

  // Initialize and listen to auth state changes
  void _initializeAuthState() {
    _firebaseService.authStateChanges.listen((User? user) {
      if (user != null) {
        _currentUser = UserModel(
          uid: user.uid,
          email: user.email ?? '',
          displayName: user.displayName,
        );
        _status = AuthStatus.authenticated;
      } else {
        _currentUser = null;
        _status = AuthStatus.unauthenticated;
      }
      // INTERVIEW NOTE: notifyListeners() updates all listening widgets
      // This is how Provider implements reactive state management
      notifyListeners();
    });
  }

  // INTERVIEW NOTE: Sign up method with async/await pattern
  /// Business logic for user registration
  Future<void> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      // Validate input
      if (!_validateEmail(email)) {
        throw Exception('Please enter a valid email address');
      }

      if (!_validatePassword(password)) {
        throw Exception('Password must be at least 6 characters');
      }

      // Call service layer
      final user = await _firebaseService.signUp(
        email: email,
        password: password,
        displayName: displayName,
      );

      _currentUser = user;
      _status = AuthStatus.authenticated;
      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _status = AuthStatus.error;
      _setLoading(false);
      rethrow; // Re-throw to let UI handle it if needed
    }
  }

  // INTERVIEW NOTE: Sign in method
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      if (!_validateEmail(email)) {
        throw Exception('Please enter a valid email address');
      }

      final user = await _firebaseService.signIn(
        email: email,
        password: password,
      );

      _currentUser = user;
      _status = AuthStatus.authenticated;
      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _status = AuthStatus.error;
      _setLoading(false);
      rethrow;
    }
  }

  // Sign out method
  Future<void> signOut() async {
    try {
      _setLoading(true);
      await _firebaseService.signOut();
      _currentUser = null;
      _status = AuthStatus.unauthenticated;
      _errorMessage = null;
      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _status = AuthStatus.error;
      _setLoading(false);
    }
  }

  // INTERVIEW NOTE: Private validation methods (Encapsulation + Single Responsibility)
  bool _validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  bool _validatePassword(String password) {
    return password.length >= 6;
  }

  // Helper method to update loading state and notify listeners
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    // Clean up resources
    super.dispose();
  }
}
