import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/expense_model.dart';

// INTERVIEW NOTE: Service class demonstrates ABSTRACTION principle
// Hides complex Firebase operations behind simple method calls
// This is a Singleton pattern implementation for single instance across app

class FirebaseService {
  // Singleton pattern - ensures only one instance exists
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  // Firebase instances
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection reference for expenses
  static const String _expensesCollection = 'expenses';
  static const String _usersCollection = 'users';

  // INTERVIEW NOTE: Stream for real-time auth state changes
  // Demonstrates reactive programming in Flutter
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // INTERVIEW NOTE: AUTHENTICATION METHODS

  /// Sign up new user with email and password
  /// Returns UserModel on success, throws exception on failure
  Future<UserModel> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      // Create user in Firebase Auth
      final UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name if provided
      if (displayName != null && displayName.isNotEmpty) {
        await credential.user?.updateDisplayName(displayName);
      }

      // Create user document in Firestore
      final userModel = UserModel(
        uid: credential.user!.uid,
        email: email,
        displayName: displayName,
      );

      await _firestore
          .collection(_usersCollection)
          .doc(credential.user!.uid)
          .set(userModel.toJson());

      return userModel;
    } on FirebaseAuthException catch (e) {
      // INTERVIEW NOTE: Proper error handling with custom messages
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Sign up failed: ${e.toString()}');
    }
  }

  /// Sign in existing user
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return UserModel(
        uid: credential.user!.uid,
        email: email,
        displayName: credential.user!.displayName,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Sign in failed: ${e.toString()}');
    }
  }

  /// Sign out current user
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw Exception('Sign out failed: ${e.toString()}');
    }
  }

  // INTERVIEW NOTE: FIRESTORE CRUD OPERATIONS FOR EXPENSES

  /// Add new expense to Firestore
  /// Auto-generates document ID
  Future<String> addExpense(ExpenseModel expense) async {
    try {
      final docRef = await _firestore
          .collection(_expensesCollection)
          .add(expense.toFirestore());

      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add expense: ${e.toString()}');
    }
  }

  /// Get all expenses for a specific user
  /// Returns Stream for real-time updates (INTERVIEW NOTE: Reactive programming)
  Stream<List<ExpenseModel>> getExpensesStream(String userId) {
    try {
      debugPrint('🔥 FirebaseService: Setting up expenses stream for userId: $userId');

      return _firestore
          .collection(_expensesCollection)
          .where('userId', isEqualTo: userId)
          .snapshots()
          .map((snapshot) {
        debugPrint('🔥 FirebaseService: Snapshot received with ${snapshot.docs.length} documents');

        // Get all expenses and sort in memory to avoid composite index requirement
        final expenses = snapshot.docs
            .map((doc) {
              debugPrint('🔥 Processing doc: ${doc.id}');
              return ExpenseModel.fromFirestore(doc);
            })
            .toList();

        // Sort by date in descending order (newest first)
        expenses.sort((a, b) => b.date.compareTo(a.date));

        debugPrint('✅ FirebaseService: Returning ${expenses.length} expenses');
        return expenses;
      });
    } catch (e) {
      debugPrint('❌ FirebaseService: Error in getExpensesStream: $e');
      throw Exception('Failed to get expenses: ${e.toString()}');
    }
  }

  /// Get expenses for a specific month
  /// Useful for monthly summary feature
  Future<List<ExpenseModel>> getExpensesByMonth({
    required String userId,
    required int year,
    required int month,
  }) async {
    try {
      final startDate = DateTime(year, month, 1);
      final endDate = DateTime(year, month + 1, 0, 23, 59, 59);

      // Query only by userId, then filter by date in memory
      final snapshot = await _firestore
          .collection(_expensesCollection)
          .where('userId', isEqualTo: userId)
          .get();

      // Filter and sort in memory
      final expenses = snapshot.docs
          .map((doc) => ExpenseModel.fromFirestore(doc))
          .where((expense) =>
              expense.date.isAfter(startDate.subtract(const Duration(days: 1))) &&
              expense.date.isBefore(endDate.add(const Duration(days: 1))))
          .toList();

      expenses.sort((a, b) => b.date.compareTo(a.date));

      return expenses;
    } catch (e) {
      throw Exception('Failed to get monthly expenses: ${e.toString()}');
    }
  }

  /// Get expenses by category
  Future<List<ExpenseModel>> getExpensesByCategory({
    required String userId,
    required ExpenseCategory category,
  }) async {
    try {
      final snapshot = await _firestore
          .collection(_expensesCollection)
          .where('userId', isEqualTo: userId)
          .where('category', isEqualTo: category.value)
          .get();

      // Sort in memory
      final expenses = snapshot.docs
          .map((doc) => ExpenseModel.fromFirestore(doc))
          .toList();

      expenses.sort((a, b) => b.date.compareTo(a.date));

      return expenses;
    } catch (e) {
      throw Exception('Failed to get expenses by category: ${e.toString()}');
    }
  }

  /// Update existing expense
  Future<void> updateExpense(ExpenseModel expense) async {
    try {
      await _firestore
          .collection(_expensesCollection)
          .doc(expense.id)
          .update(expense.toFirestore());
    } catch (e) {
      throw Exception('Failed to update expense: ${e.toString()}');
    }
  }

  /// Delete expense by ID
  Future<void> deleteExpense(String expenseId) async {
    try {
      await _firestore
          .collection(_expensesCollection)
          .doc(expenseId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete expense: ${e.toString()}');
    }
  }

  /// Get total expenses for a user
  Future<double> getTotalExpenses(String userId) async {
    try {
      final snapshot = await _firestore
          .collection(_expensesCollection)
          .where('userId', isEqualTo: userId)
          .get();

      double total = 0.0;
      for (var doc in snapshot.docs) {
        final data = doc.data();
        total += (data['amount'] as num).toDouble();
      }

      return total;
    } catch (e) {
      throw Exception('Failed to calculate total expenses: ${e.toString()}');
    }
  }

  // INTERVIEW NOTE: Private helper method for consistent error handling
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'user-not-found':
        return 'No user found for this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This user has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      default:
        return 'Authentication error: ${e.message}';
    }
  }
}
