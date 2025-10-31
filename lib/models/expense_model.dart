import 'package:cloud_firestore/cloud_firestore.dart';

// INTERVIEW NOTE: Enum for type safety - better than using Strings
// Demonstrates OOP principle of using strong typing
enum ExpenseCategory {
  food,
  transport,
  bills,
  shopping,
  entertainment,
  healthcare,
  education,
  other,
}

// Extension to convert enum to user-friendly strings
extension ExpenseCategoryExtension on ExpenseCategory {
  String get displayName {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.transport:
        return 'Transport';
      case ExpenseCategory.bills:
        return 'Bills';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.healthcare:
        return 'Healthcare';
      case ExpenseCategory.education:
        return 'Education';
      case ExpenseCategory.other:
        return 'Other';
    }
  }

  // Convert enum to string for storage
  String get value => toString().split('.').last;
}

// INTERVIEW NOTE: Complete data model with proper encapsulation
// Shows OOP principles: Encapsulation, Abstraction, and proper data handling
class ExpenseModel {
  final String _id;
  final String _title;
  final double _amount;
  final ExpenseCategory _category;
  final DateTime _date;
  final String _userId;
  final String? _description;

  // Constructor with named parameters (Dart best practice)
  ExpenseModel({
    required String id,
    required String title,
    required double amount,
    required ExpenseCategory category,
    required DateTime date,
    required String userId,
    String? description,
  })  : _id = id,
        _title = title,
        _amount = amount,
        _category = category,
        _date = date,
        _userId = userId,
        _description = description;

  // INTERVIEW NOTE: Getters provide read-only access (Encapsulation)
  String get id => _id;
  String get title => _title;
  double get amount => _amount;
  ExpenseCategory get category => _category;
  DateTime get date => _date;
  String get userId => _userId;
  String? get description => _description;

  // INTERVIEW NOTE: Factory constructor for Firestore deserialization
  // Handles Timestamp conversion from Firestore
  factory ExpenseModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ExpenseModel(
      id: doc.id,
      title: data['title'] as String,
      amount: (data['amount'] as num).toDouble(),
      category: _categoryFromString(data['category'] as String),
      date: (data['date'] as Timestamp).toDate(),
      userId: data['userId'] as String,
      description: data['description'] as String?,
    );
  }

  // INTERVIEW NOTE: Factory constructor for JSON (REST API responses)
  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      category: _categoryFromString(json['category'] as String? ?? 'other'),
      date: json['date'] != null
          ? DateTime.parse(json['date'] as String)
          : DateTime.now(),
      userId: json['userId']?.toString() ?? '',
      description: json['description'] as String?,
    );
  }

  // INTERVIEW NOTE: Convert to Map for Firestore storage
  // Note: We don't include 'id' as Firestore manages document IDs separately
  Map<String, dynamic> toFirestore() {
    return {
      'title': _title,
      'amount': _amount,
      'category': _category.value,
      'date': Timestamp.fromDate(_date),
      'userId': _userId,
      'description': _description,
    };
  }

  // Convert to JSON for general use
  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'title': _title,
      'amount': _amount,
      'category': _category.value,
      'date': _date.toIso8601String(),
      'userId': _userId,
      'description': _description,
    };
  }

  // INTERVIEW NOTE: Helper method to convert string to enum
  // Private static method - demonstrates encapsulation
  static ExpenseCategory _categoryFromString(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return ExpenseCategory.food;
      case 'transport':
        return ExpenseCategory.transport;
      case 'bills':
        return ExpenseCategory.bills;
      case 'shopping':
        return ExpenseCategory.shopping;
      case 'entertainment':
        return ExpenseCategory.entertainment;
      case 'healthcare':
        return ExpenseCategory.healthcare;
      case 'education':
        return ExpenseCategory.education;
      default:
        return ExpenseCategory.other;
    }
  }

  // INTERVIEW NOTE: copyWith method for immutable object updates
  // Common pattern in Flutter for state management
  ExpenseModel copyWith({
    String? id,
    String? title,
    double? amount,
    ExpenseCategory? category,
    DateTime? date,
    String? userId,
    String? description,
  }) {
    return ExpenseModel(
      id: id ?? _id,
      title: title ?? _title,
      amount: amount ?? _amount,
      category: category ?? _category,
      date: date ?? _date,
      userId: userId ?? _userId,
      description: description ?? _description,
    );
  }

  @override
  String toString() {
    return 'ExpenseModel(id: $_id, title: $_title, amount: \$$_amount, category: ${_category.displayName}, date: $_date)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ExpenseModel && other._id == _id;
  }

  @override
  int get hashCode => _id.hashCode;
}
