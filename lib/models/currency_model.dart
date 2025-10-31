// INTERVIEW NOTE: Currency model for multi-currency support
// Demonstrates enum usage and extension methods

enum Currency {
  inr,  // Indian Rupee
  usd,  // US Dollar
  eur,  // Euro
  gbp,  // British Pound
  jpy,  // Japanese Yen
  cny,  // Chinese Yuan
  aud,  // Australian Dollar
  cad,  // Canadian Dollar
}

extension CurrencyExtension on Currency {
  String get symbol {
    switch (this) {
      case Currency.inr:
        return '₹';
      case Currency.usd:
        return '\$';
      case Currency.eur:
        return '€';
      case Currency.gbp:
        return '£';
      case Currency.jpy:
        return '¥';
      case Currency.cny:
        return '¥';
      case Currency.aud:
        return 'A\$';
      case Currency.cad:
        return 'C\$';
    }
  }

  String get displayName {
    switch (this) {
      case Currency.inr:
        return 'Indian Rupee (₹)';
      case Currency.usd:
        return 'US Dollar (\$)';
      case Currency.eur:
        return 'Euro (€)';
      case Currency.gbp:
        return 'British Pound (£)';
      case Currency.jpy:
        return 'Japanese Yen (¥)';
      case Currency.cny:
        return 'Chinese Yuan (¥)';
      case Currency.aud:
        return 'Australian Dollar (A\$)';
      case Currency.cad:
        return 'Canadian Dollar (C\$)';
    }
  }

  String get code {
    switch (this) {
      case Currency.inr:
        return 'INR';
      case Currency.usd:
        return 'USD';
      case Currency.eur:
        return 'EUR';
      case Currency.gbp:
        return 'GBP';
      case Currency.jpy:
        return 'JPY';
      case Currency.cny:
        return 'CNY';
      case Currency.aud:
        return 'AUD';
      case Currency.cad:
        return 'CAD';
    }
  }

  String get value => toString().split('.').last;

  static Currency fromString(String value) {
    switch (value.toLowerCase()) {
      case 'inr':
        return Currency.inr;
      case 'usd':
        return Currency.usd;
      case 'eur':
        return Currency.eur;
      case 'gbp':
        return Currency.gbp;
      case 'jpy':
        return Currency.jpy;
      case 'cny':
        return Currency.cny;
      case 'aud':
        return Currency.aud;
      case 'cad':
        return Currency.cad;
      default:
        return Currency.inr; // Default to INR
    }
  }
}
