import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/currency_model.dart';

// INTERVIEW NOTE: Settings ViewModel for app preferences
// Uses SharedPreferences for local storage

class SettingsViewModel extends ChangeNotifier {
  Currency _selectedCurrency = Currency.inr; // Default to Indian Rupee
  static const String _currencyKey = 'selected_currency';

  Currency get selectedCurrency => _selectedCurrency;
  String get currencySymbol => _selectedCurrency.symbol;

  SettingsViewModel() {
    _loadCurrency();
  }

  // Load saved currency from SharedPreferences
  Future<void> _loadCurrency() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCurrency = prefs.getString(_currencyKey);

      if (savedCurrency != null) {
        _selectedCurrency = CurrencyExtension.fromString(savedCurrency);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading currency: $e');
    }
  }

  // Save selected currency
  Future<void> setCurrency(Currency currency) async {
    try {
      _selectedCurrency = currency;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_currencyKey, currency.value);

      debugPrint('Currency changed to: ${currency.displayName}');
    } catch (e) {
      debugPrint('Error saving currency: $e');
    }
  }
}
