import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../viewmodels/expense_viewmodel.dart';
import '../../viewmodels/settings_viewmodel.dart';
import '../../models/expense_model.dart';
import '../../models/currency_model.dart';
import '../../widgets/expense_card.dart';
import '../../widgets/loading_indicator.dart';
import '../expense/add_expense_screen.dart';
import '../expense/expense_list_screen.dart';
import '../expense/edit_expense_screen.dart';
import '../settings/settings_screen.dart';

// INTERVIEW NOTE: Home screen demonstrates dashboard UI with real-time data
// Shows integration of multiple ViewModels and navigation

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // INTERVIEW NOTE: Load expenses when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authViewModel = context.read<AuthViewModel>();
      final expenseViewModel = context.read<ExpenseViewModel>();

      final user = authViewModel.currentUser;

      debugPrint('🏠 HomeScreen initState - User: ${user?.email ?? "NULL"}');
      debugPrint('🏠 Auth Status: ${authViewModel.status}');

      if (user != null) {
        debugPrint('✅ Loading expenses for user: ${user.uid}');
        expenseViewModel.loadExpenses(user.uid);
      } else {
        debugPrint('⚠️ WARNING: User is null in HomeScreen');
      }
    });
  }

  Future<void> _handleRefresh() async {
    final authViewModel = context.read<AuthViewModel>();
    final expenseViewModel = context.read<ExpenseViewModel>();

    if (authViewModel.currentUser != null) {
      await expenseViewModel.refreshExpenses(authViewModel.currentUser!.uid);
    }
  }

  Future<void> _loadSampleData() async {
    final authViewModel = context.read<AuthViewModel>();
    final expenseViewModel = context.read<ExpenseViewModel>();

    if (authViewModel.currentUser != null) {
      try {
        await expenseViewModel.fetchSampleExpenses(authViewModel.currentUser!.uid);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Sample expenses loaded successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to load sample data: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<AuthViewModel, ExpenseViewModel, SettingsViewModel>(
      builder: (context, authViewModel, expenseViewModel, settingsViewModel, child) {
        final currentUser = authViewModel.currentUser;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Finance Tracker'),
            centerTitle: true,
            actions: [
              // Settings Button
              IconButton(
                icon: const Icon(Icons.settings),
                tooltip: 'Settings',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  );
                },
              ),
              // Load Sample Data Button
              IconButton(
                icon: const Icon(Icons.cloud_download),
                tooltip: 'Load Sample Data',
                onPressed: expenseViewModel.isLoading ? null : _loadSampleData,
              ),
              // Logout Button
              IconButton(
                icon: const Icon(Icons.logout),
                tooltip: 'Logout',
                onPressed: () async {
                  await authViewModel.signOut();
                  if (mounted) {
                    Navigator.of(context).pushReplacementNamed('/login');
                  }
                },
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: _handleRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // INTERVIEW NOTE: Summary Card with gradient background
                  _buildSummaryCard(
                    context,
                    currentUser?.displayName ?? 'User',
                    expenseViewModel,
                    settingsViewModel,
                  ),

                  const SizedBox(height: 16),

                  // Category Summary
                  _buildCategorySummary(context, expenseViewModel, settingsViewModel),

                  const SizedBox(height: 16),

                  // Recent Expenses Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Recent Expenses',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const ExpenseListScreen(),
                              ),
                            );
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                  ),

                  // Recent Expenses List
                  _buildRecentExpensesList(expenseViewModel, settingsViewModel),
                ],
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Add Expense'),
          ),
        );
      },
    );
  }

  Widget _buildSummaryCard(
    BuildContext context,
    String userName,
    ExpenseViewModel expenseViewModel,
    SettingsViewModel settingsViewModel,
  ) {
    final currencyFormat = NumberFormat.currency(
      symbol: settingsViewModel.selectedCurrency.symbol,
    );

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back, $userName!',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Total Expenses',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            currencyFormat.format(expenseViewModel.totalExpenses),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 32,
            runSpacing: 16,
            children: [
              _buildStatItem(
                'Transactions',
                expenseViewModel.expensesCount.toString(),
                Icons.receipt_long,
              ),
              _buildStatItem(
                'Categories',
                expenseViewModel.categoryTotals.length.toString(),
                Icons.category,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategorySummary(
    BuildContext context,
    ExpenseViewModel expenseViewModel,
    SettingsViewModel settingsViewModel,
  ) {
    final categoryTotals = expenseViewModel.categoryTotals;
    final currencyFormat = NumberFormat.currency(
      symbol: settingsViewModel.selectedCurrency.symbol,
    );

    if (categoryTotals.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Spending by Category',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categoryTotals.length,
            itemBuilder: (context, index) {
              final entry = categoryTotals.entries.elementAt(index);
              return _buildCategoryCard(
                entry.key,
                entry.value,
                currencyFormat,
                expenseViewModel,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(
    ExpenseCategory category,
    double amount,
    NumberFormat currencyFormat,
    ExpenseViewModel expenseViewModel,
  ) {
    return InkWell(
      onTap: () {
        // Filter by category and navigate to expense list
        expenseViewModel.filterByCategory(category);
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const ExpenseListScreen()),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _getCategoryColor(category).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _getCategoryColor(category).withOpacity(0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              _getCategoryIcon(category),
              color: _getCategoryColor(category),
              size: 28,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.displayName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  currencyFormat.format(amount),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _getCategoryColor(category),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentExpensesList(
    ExpenseViewModel expenseViewModel,
    SettingsViewModel settingsViewModel,
  ) {
    if (expenseViewModel.loadingState == ExpenseLoadingState.loading) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: LoadingIndicator(message: 'Loading expenses...'),
      );
    }

    if (expenseViewModel.expenses.isEmpty) {
      return _buildEmptyState();
    }

    // Show only first 5 expenses
    final recentExpenses = expenseViewModel.expenses.take(5).toList();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: recentExpenses.length,
      itemBuilder: (context, index) {
        final expense = recentExpenses[index];
        return ExpenseCard(
          expense: expense,
          currencySymbol: settingsViewModel.selectedCurrency.symbol,
          onEdit: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => EditExpenseScreen(expense: expense),
              ),
            );
          },
          onDelete: () async {
            await expenseViewModel.deleteExpense(expense.id);
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Expense deleted')),
              );
            }
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No expenses yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to add your first expense',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods for category styling
  IconData _getCategoryIcon(ExpenseCategory category) {
    switch (category) {
      case ExpenseCategory.food:
        return Icons.restaurant;
      case ExpenseCategory.transport:
        return Icons.directions_car;
      case ExpenseCategory.bills:
        return Icons.receipt_long;
      case ExpenseCategory.shopping:
        return Icons.shopping_bag;
      case ExpenseCategory.entertainment:
        return Icons.movie;
      case ExpenseCategory.healthcare:
        return Icons.local_hospital;
      case ExpenseCategory.education:
        return Icons.school;
      case ExpenseCategory.other:
        return Icons.more_horiz;
    }
  }

  Color _getCategoryColor(ExpenseCategory category) {
    switch (category) {
      case ExpenseCategory.food:
        return Colors.orange;
      case ExpenseCategory.transport:
        return Colors.blue;
      case ExpenseCategory.bills:
        return Colors.purple;
      case ExpenseCategory.shopping:
        return Colors.pink;
      case ExpenseCategory.entertainment:
        return Colors.red;
      case ExpenseCategory.healthcare:
        return Colors.green;
      case ExpenseCategory.education:
        return Colors.indigo;
      case ExpenseCategory.other:
        return Colors.grey;
    }
  }
}
