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
import 'edit_expense_screen.dart';

// INTERVIEW NOTE: Expense List screen with filtering and pull-to-refresh
// Demonstrates ListView, filtering, and real-time data updates

class ExpenseListScreen extends StatefulWidget {
  const ExpenseListScreen({super.key});

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer3<AuthViewModel, ExpenseViewModel, SettingsViewModel>(
      builder: (context, authViewModel, expenseViewModel, settingsViewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('All Expenses'),
            centerTitle: true,
            actions: [
              // Filter Button
              PopupMenuButton<ExpenseCategory?>(
                icon: const Icon(Icons.filter_list),
                tooltip: 'Filter by category',
                onSelected: (category) {
                  expenseViewModel.filterByCategory(category);
                },
                itemBuilder: (context) {
                  return [
                    const PopupMenuItem(
                      value: null,
                      child: Row(
                        children: [
                          Icon(Icons.clear_all),
                          SizedBox(width: 12),
                          Text('All Categories'),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    ...ExpenseCategory.values.map((category) {
                      return PopupMenuItem(
                        value: category,
                        child: Row(
                          children: [
                            Icon(
                              _getCategoryIcon(category),
                              color: _getCategoryColor(category),
                            ),
                            const SizedBox(width: 12),
                            Text(category.displayName),
                          ],
                        ),
                      );
                    }),
                  ];
                },
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              if (authViewModel.currentUser != null) {
                await expenseViewModel.refreshExpenses(
                  authViewModel.currentUser!.uid,
                );
              }
            },
            child: Column(
              children: [
                // Summary Header
                _buildSummaryHeader(expenseViewModel, settingsViewModel),

                // Active Filter Chip
                if (expenseViewModel.selectedCategory != null)
                  _buildFilterChip(expenseViewModel),

                // Expenses List
                Expanded(
                  child: _buildExpensesList(expenseViewModel, settingsViewModel),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSummaryHeader(
    ExpenseViewModel expenseViewModel,
    SettingsViewModel settingsViewModel,
  ) {
    final currencyFormat = NumberFormat.currency(
      symbol: settingsViewModel.selectedCurrency.symbol,
    );
    final filteredExpenses = expenseViewModel.filteredExpenses;
    final total = filteredExpenses.fold<double>(
      0.0,
      (sum, expense) => sum + expense.amount,
    );

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[600]!, Colors.blue[400]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                expenseViewModel.selectedCategory != null
                    ? '${expenseViewModel.selectedCategory!.displayName} Total'
                    : 'Total Expenses',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                currencyFormat.format(total),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.receipt_long,
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(height: 4),
                Text(
                  '${filteredExpenses.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(ExpenseViewModel expenseViewModel) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Chip(
        avatar: Icon(
          _getCategoryIcon(expenseViewModel.selectedCategory!),
          color: _getCategoryColor(expenseViewModel.selectedCategory!),
          size: 20,
        ),
        label: Text(
          'Filtered: ${expenseViewModel.selectedCategory!.displayName}',
        ),
        deleteIcon: const Icon(Icons.close, size: 18),
        onDeleted: () {
          expenseViewModel.clearFilter();
        },
      ),
    );
  }

  Widget _buildExpensesList(
    ExpenseViewModel expenseViewModel,
    SettingsViewModel settingsViewModel,
  ) {
    if (expenseViewModel.loadingState == ExpenseLoadingState.loading) {
      return const LoadingIndicator(message: 'Loading expenses...');
    }

    final expenses = expenseViewModel.filteredExpenses;

    if (expenses.isEmpty) {
      return _buildEmptyState(expenseViewModel.selectedCategory != null);
    }

    // INTERVIEW NOTE: Group expenses by date for better UX
    final groupedExpenses = _groupExpensesByDate(expenses);

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: groupedExpenses.length,
      itemBuilder: (context, index) {
        final dateKey = groupedExpenses.keys.elementAt(index);
        final dateExpenses = groupedExpenses[dateKey]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDateHeader(dateKey, dateExpenses, settingsViewModel),
            ...dateExpenses.map((expense) {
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
                  final confirmed = await _showDeleteConfirmation(expense);
                  if (confirmed && mounted) {
                    await expenseViewModel.deleteExpense(expense.id);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${expense.title} deleted'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    }
                  }
                },
              );
            }),
          ],
        );
      },
    );
  }

  Widget _buildDateHeader(
    String date,
    List<ExpenseModel> expenses,
    SettingsViewModel settingsViewModel,
  ) {
    final total = expenses.fold<double>(
      0.0,
      (sum, expense) => sum + expense.amount,
    );
    final currencyFormat = NumberFormat.currency(
      symbol: settingsViewModel.selectedCurrency.symbol,
    );

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            date,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          Text(
            currencyFormat.format(total),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isFiltered) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isFiltered ? Icons.filter_list_off : Icons.receipt_long_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              isFiltered ? 'No expenses in this category' : 'No expenses yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isFiltered
                  ? 'Try selecting a different category'
                  : 'Start adding your expenses to track them here',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // INTERVIEW NOTE: Helper method to group expenses by date
  Map<String, List<ExpenseModel>> _groupExpensesByDate(
    List<ExpenseModel> expenses,
  ) {
    final Map<String, List<ExpenseModel>> grouped = {};
    final dateFormat = DateFormat('EEEE, MMM dd, yyyy');

    for (var expense in expenses) {
      final dateKey = dateFormat.format(expense.date);
      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(expense);
    }

    return grouped;
  }

  Future<bool> _showDeleteConfirmation(ExpenseModel expense) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Expense'),
        content: Text('Are you sure you want to delete "${expense.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  // Helper methods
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
