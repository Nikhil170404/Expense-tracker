import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/expense_model.dart';

// INTERVIEW NOTE: API Service demonstrates REST API integration
// Shows proper HTTP client usage, JSON parsing, and error handling

class ApiService {
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Base URL for JSONPlaceholder API
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // HTTP client
  final http.Client _client = http.Client();

  // INTERVIEW NOTE: Fetch sample financial data from JSONPlaceholder
  /// We use the 'posts' endpoint and transform it to expenses for demo purposes
  /// In real app, this would be your actual financial API
  Future<List<ExpenseModel>> fetchSampleExpenses(String userId) async {
    try {
      // INTERVIEW NOTE: Making HTTP GET request
      final response = await _client.get(
        Uri.parse('$_baseUrl/posts?_limit=10'),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout');
        },
      );

      // INTERVIEW NOTE: Check HTTP status code
      if (response.statusCode == 200) {
        // Parse JSON response
        final List<dynamic> jsonData = json.decode(response.body);

        // INTERVIEW NOTE: Transform API data to ExpenseModel objects
        // Shows data transformation and mapping
        return jsonData.map((item) {
          return _transformToExpenseModel(item, userId);
        }).toList();
      } else {
        throw Exception('Failed to load data. Status: ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } on FormatException catch (e) {
      throw Exception('Invalid JSON format: ${e.message}');
    } catch (e) {
      throw Exception('Failed to fetch sample expenses: ${e.toString()}');
    }
  }

  /// Fetch a single post (can be used for detailed view)
  Future<Map<String, dynamic>> fetchPostById(int id) async {
    try {
      final response = await _client.get(
        Uri.parse('$_baseUrl/posts/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load post');
      }
    } catch (e) {
      throw Exception('Failed to fetch post: ${e.toString()}');
    }
  }

  // INTERVIEW NOTE: POST request example (for reference)
  /// Example of how to send data to an API
  Future<bool> postExpenseToApi(ExpenseModel expense) async {
    try {
      final response = await _client.post(
        Uri.parse('$_baseUrl/posts'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(expense.toJson()),
      ).timeout(const Duration(seconds: 10));

      return response.statusCode == 201;
    } catch (e) {
      throw Exception('Failed to post expense: ${e.toString()}');
    }
  }

  // INTERVIEW NOTE: Private helper to transform API data to our model
  /// Shows how to adapt external API data to our app's data structure
  ExpenseModel _transformToExpenseModel(
    Map<String, dynamic> apiData,
    String userId,
  ) {
    // Extract data from API response
    final int postId = apiData['id'] as int;
    final String title = apiData['title'] as String;
    final String body = apiData['body'] as String;

    // Generate pseudo-random expense details from post data
    // In real app, this data would come directly from the API
    final double amount = _generateAmountFromId(postId);
    final ExpenseCategory category = _generateCategoryFromId(postId);
    final DateTime date = _generateDateFromId(postId);

    return ExpenseModel(
      id: 'api_$postId',
      title: _truncateTitle(title),
      amount: amount,
      category: category,
      date: date,
      userId: userId,
      description: body,
    );
  }

  // Helper methods for demo data generation
  double _generateAmountFromId(int id) {
    // Generate amount between 10 and 500
    return ((id * 17) % 491 + 10).toDouble();
  }

  ExpenseCategory _generateCategoryFromId(int id) {
    final categories = ExpenseCategory.values;
    return categories[id % categories.length];
  }

  DateTime _generateDateFromId(int id) {
    // Generate date within last 30 days
    final daysAgo = id % 30;
    return DateTime.now().subtract(Duration(days: daysAgo));
  }

  String _truncateTitle(String title) {
    if (title.length > 30) {
      return '${title.substring(0, 27)}...';
    }
    return title;
  }

  // INTERVIEW NOTE: Clean up resources
  void dispose() {
    _client.close();
  }
}

// INTERVIEW NOTE: Example of custom exception class (OOP - Inheritance)
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}
