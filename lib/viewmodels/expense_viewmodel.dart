import 'package:flutter/foundation.dart';
import '../models/expense_model.dart';
import '../services/firebase_service.dart';
import '../services/api_service.dart';
import 'dart:async';

// INTERVIEW NOTE: ExpenseViewModel handles all expense-related business logic
// Demonstrates MVVM pattern with Provider state management

enum ExpenseLoadingState {
  initial,
  loading,
  loaded,
  error,
}

class ExpenseViewModel extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  final ApiService _apiService = ApiService();

  // Private state variables
  List<ExpenseModel> _expenses = [];
  ExpenseLoadingState _loadingState = ExpenseLoadingState.initial;
  String? _errorMessage;
  bool _isLoading = false;
  ExpenseCategory? _selectedCategory;
  StreamSubscription<List<ExpenseModel>>? _expenseSubscription;

  // Public getters
  List<ExpenseModel> get expenses => _expenses;
  ExpenseLoadingState get loadingState => _loadingState;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  ExpenseCategory? get selectedCategory => _selectedCategory;

  // INTERVIEW NOTE: Computed properties (business logic)
  /// Calculate total expenses
  double get totalExpenses {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  /// Get expenses count
  int get expensesCount => _expenses.length;

  /// Get expenses grouped by category
  Map<ExpenseCategory, List<ExpenseModel>> get expensesByCategory {
    final Map<ExpenseCategory, List<ExpenseModel>> grouped = {};

    for (var expense in _expenses) {
      if (!grouped.containsKey(expense.category)) {
        grouped[expense.category] = [];
      }
      grouped[expense.category]!.add(expense);
    }

    return grouped;
  }

  /// Get category totals for charts/summary
  Map<ExpenseCategory, double> get categoryTotals {
    final Map<ExpenseCategory, double> totals = {};

    for (var expense in _expenses) {
      totals[expense.category] =
          (totals[expense.category] ?? 0.0) + expense.amount;
    }

    return totals;
  }

  /// Get filtered expenses by selected category
  List<ExpenseModel> get filteredExpenses {
    if (_selectedCategory == null) {
      return _expenses;
    }
    return _expenses
        .where((expense) => expense.category == _selectedCategory)
        .toList();
  }

  // INTERVIEW NOTE: Load expenses with real-time updates using Streams
  /// Demonstrates reactive programming with Firestore streams
  void loadExpenses(String userId) {
    try {
      debugPrint('📊 ExpenseViewModel: Loading expenses for userId: $userId');
      _setLoadingState(ExpenseLoadingState.loading);
      _errorMessage = null;

      // Cancel previous subscription if exists
      _expenseSubscription?.cancel();

      // Subscribe to real-time updates
      _expenseSubscription = _firebaseService
          .getExpensesStream(userId)
          .listen(
            (expenses) {
              debugPrint('✅ ExpenseViewModel: Received ${expenses.length} expenses from Firestore');
              _expenses = expenses;
              _setLoadingState(ExpenseLoadingState.loaded);

              // Log first expense for debugging
              if (expenses.isNotEmpty) {
                debugPrint('📝 First expense: ${expenses.first.title} - \$${expenses.first.amount}');
              }
            },
            onError: (error) {
              debugPrint('❌ ExpenseViewModel: Error loading expenses: $error');
              _errorMessage = error.toString();
              _setLoadingState(ExpenseLoadingState.error);
            },
          );
    } catch (e) {
      debugPrint('❌ ExpenseViewModel: Exception in loadExpenses: $e');
      _errorMessage = e.toString();
      _setLoadingState(ExpenseLoadingState.error);
    }
  }

  // INTERVIEW NOTE: Add expense method
  Future<void> addExpense(ExpenseModel expense) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      await _firebaseService.addExpense(expense);

      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      rethrow;
    }
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      await _firebaseService.deleteExpense(expenseId);

      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      rethrow;
    }
  }

  // Update expense
  Future<void> updateExpense(ExpenseModel expense) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      await _firebaseService.updateExpense(expense);

      _setLoading(false);
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      rethrow;
    }
  }

  // INTERVIEW NOTE: Fetch sample data from REST API
  /// Demonstrates REST API integration and error handling
  Future<void> fetchSampleExpenses(String userId) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      final sampleExpenses = await _apiService.fetchSampleExpenses(userId);

      // Add each sample expense to Firestore
      for (var expense in sampleExpenses) {
        await _firebaseService.addExpense(expense);
      }

      _setLoading(false);
    } catch (e) {
      _errorMessage = 'Failed to fetch sample data: ${e.toString()}';
      _setLoading(false);
      rethrow;
    }
  }

  // INTERVIEW NOTE: Get monthly summary
  Future<Map<String, dynamic>> getMonthlySummary({
    required String userId,
    required int year,
    required int month,
  }) async {
    try {
      final expenses = await _firebaseService.getExpensesByMonth(
        userId: userId,
        year: year,
        month: month,
      );

      double total = 0.0;
      final categoryTotals = <ExpenseCategory, double>{};

      for (var expense in expenses) {
        total += expense.amount;
        categoryTotals[expense.category] =
            (categoryTotals[expense.category] ?? 0.0) + expense.amount;
      }

      return {
        'total': total,
        'count': expenses.length,
        'categoryTotals': categoryTotals,
        'expenses': expenses,
      };
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    }
  }

  // Get expenses by category
  Future<List<ExpenseModel>> getExpensesByCategory({
    required String userId,
    required ExpenseCategory category,
  }) async {
    try {
      return await _firebaseService.getExpensesByCategory(
        userId: userId,
        category: category,
      );
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    }
  }

  // Filter by category
  void filterByCategory(ExpenseCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Clear filter
  void clearFilter() {
    _selectedCategory = null;
    notifyListeners();
  }

  // Refresh expenses (for pull-to-refresh)
  Future<void> refreshExpenses(String userId) async {
    loadExpenses(userId);
  }

  // Helper methods
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setLoadingState(ExpenseLoadingState state) {
    _loadingState = state;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // INTERVIEW NOTE: Clean up resources when ViewModel is disposed
  @override
  void dispose() {
    _expenseSubscription?.cancel();
    super.dispose();
  }
}
