# Finance Expense Tracker - Flutter App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.9.2-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![Firebase](https://img.shields.io/badge/Firebase-Latest-orange.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

**A comprehensive cross-platform mobile application for tracking personal finances**

Built with Flutter, Firebase, and REST API integration - Interview Ready Project

</div>

---

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Architecture](#architecture)
- [Setup Instructions](#setup-instructions)
- [Firebase Setup](#firebase-setup)
- [Running the App](#running-the-app)
- [Key Concepts Demonstrated](#key-concepts-demonstrated)
- [Interview Preparation](#interview-preparation)
- [Screenshots](#screenshots)
- [Future Enhancements](#future-enhancements)
- [Contributing](#contributing)

---

## 🎯 Overview

Finance Expense Tracker is a full-featured mobile application that demonstrates modern Flutter development practices, clean architecture, and industry-standard design patterns. This project showcases:

- **MVVM Architecture Pattern** for separation of concerns
- **Provider State Management** for reactive UI updates
- **Firebase Integration** for authentication and data persistence
- **REST API Integration** with proper error handling
- **OOP Principles** including encapsulation, abstraction, and inheritance
- **Material Design 3** UI/UX guidelines
- **Responsive Design** for different screen sizes

---

## ✅ Features

### Core Functionality
- ✅ **User Authentication**
  - Email/Password signup and login
  - Firebase Authentication integration
  - Persistent login sessions
  - Secure logout functionality

- ✅ **Expense Management**
  - Add new expenses with title, amount, category, and date
  - View all expenses in a categorized list
  - Delete expenses with swipe-to-delete gesture
  - Pull-to-refresh for real-time updates

- ✅ **Category Tracking**
  - 8 expense categories (Food, Transport, Bills, Shopping, Entertainment, Healthcare, Education, Other)
  - Visual category icons and color coding
  - Filter expenses by category
  - Category-wise spending summary

- ✅ **Dashboard & Analytics**
  - Total expense calculation
  - Transaction count display
  - Category-wise breakdown
  - Recent expenses preview
  - Monthly summary view

- ✅ **REST API Integration**
  - Fetch sample data from JSONPlaceholder API
  - Proper JSON parsing and error handling
  - HTTP GET/POST request demonstrations

- ✅ **Responsive UI**
  - Material Design 3 components
  - Custom animations and transitions
  - Adaptive layouts for different screen sizes
  - Loading states and error handling

---

## 🛠 Tech Stack

### Frontend
- **Framework:** Flutter 3.9.2
- **Language:** Dart 3.0+
- **UI:** Material Design 3

### Backend & Services
- **Authentication:** Firebase Auth
- **Database:** Cloud Firestore
- **API:** JSONPlaceholder (REST API demo)

### State Management
- **Pattern:** MVVM (Model-View-ViewModel)
- **Package:** Provider 6.1.2

### Dependencies
```yaml
dependencies:
  # Core
  flutter: sdk: flutter
  cupertino_icons: ^1.0.8

  # Firebase
  firebase_core: ^3.8.1
  firebase_auth: ^5.3.3
  cloud_firestore: ^5.5.2

  # State Management
  provider: ^6.1.2

  # HTTP & API
  http: ^1.2.2

  # Utilities
  intl: ^0.19.0
```

---

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point with Provider setup
├── models/                            # Data models
│   ├── expense_model.dart            # Expense data class with JSON serialization
│   └── user_model.dart               # User data class
├── viewmodels/                        # Business logic layer (MVVM)
│   ├── auth_viewmodel.dart           # Authentication logic
│   └── expense_viewmodel.dart        # Expense management logic
├── views/                             # UI layer (MVVM)
│   ├── auth/
│   │   ├── login_screen.dart         # Login UI
│   │   └── signup_screen.dart        # Registration UI
│   ├── home/
│   │   └── home_screen.dart          # Dashboard with summary
│   └── expense/
│       ├── add_expense_screen.dart   # Add expense form
│       └── expense_list_screen.dart  # All expenses with filters
├── services/                          # Service layer
│   ├── firebase_service.dart         # Firebase CRUD operations
│   └── api_service.dart              # REST API calls
└── widgets/                           # Reusable UI components
    ├── custom_button.dart            # Custom button widget
    ├── expense_card.dart             # Expense list item card
    └── loading_indicator.dart        # Loading animations
```

---

## 🏗 Architecture

### MVVM Pattern Implementation

This project follows the **Model-View-ViewModel (MVVM)** architecture pattern:

```
┌─────────────────────────────────────────────────────────────┐
│                         VIEW LAYER                          │
│  (UI Screens - LoginScreen, HomeScreen, etc.)              │
│  - Only handles UI rendering                               │
│  - Listens to ViewModel changes via Provider               │
│  - Displays data, no business logic                        │
└────────────────┬────────────────────────────────────────────┘
                 │
                 │ User Actions
                 ▼
┌─────────────────────────────────────────────────────────────┐
│                      VIEWMODEL LAYER                        │
│  (AuthViewModel, ExpenseViewModel)                         │
│  - Business logic and state management                     │
│  - Communicates with Services                              │
│  - Notifies Views of state changes                         │
│  - Extends ChangeNotifier for Provider                     │
└────────────────┬────────────────────────────────────────────┘
                 │
                 │ Data Operations
                 ▼
┌─────────────────────────────────────────────────────────────┐
│                       SERVICE LAYER                         │
│  (FirebaseService, ApiService)                            │
│  - Firebase CRUD operations                                │
│  - REST API calls                                          │
│  - Data transformation                                     │
└────────────────┬────────────────────────────────────────────┘
                 │
                 │ Data Models
                 ▼
┌─────────────────────────────────────────────────────────────┐
│                        MODEL LAYER                          │
│  (ExpenseModel, UserModel)                                 │
│  - Data structures                                         │
│  - JSON serialization/deserialization                      │
│  - Business entities                                       │
└─────────────────────────────────────────────────────────────┘
```

### Key Architecture Benefits
1. **Separation of Concerns:** UI, business logic, and data are separated
2. **Testability:** ViewModels can be unit tested independently
3. **Maintainability:** Changes in one layer don't affect others
4. **Scalability:** Easy to add new features
5. **Reusability:** ViewModels and Services can be reused

---

## 🚀 Setup Instructions

### Prerequisites
- **Flutter SDK:** Version 3.9.2 or higher
- **Dart:** Version 3.0 or higher
- **IDE:** VS Code or Android Studio
- **Firebase Project:** For authentication and database
- **Git:** For version control

### Installation Steps

1. **Clone the Repository**
   ```bash
   git clone <your-repo-url>
   cd flutter_application_1
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Verify Flutter Installation**
   ```bash
   flutter doctor
   ```

4. **Configure Firebase** (See Firebase Setup section below)

5. **Run the App**
   ```bash
   flutter run
   ```

---

## 🔥 Firebase Setup

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add Project"
3. Enter project name: `finance-expense-tracker`
4. Disable Google Analytics (optional)
5. Click "Create Project"

### Step 2: Register Your App

#### For Android:
1. Click Android icon in Firebase console
2. Enter package name: `com.example.finance_expense_tracker`
3. Download `google-services.json`
4. Place it in `android/app/`

#### For iOS:
1. Click iOS icon in Firebase console
2. Enter bundle ID: `com.example.financeExpenseTracker`
3. Download `GoogleService-Info.plist`
4. Place it in `ios/Runner/`

### Step 3: Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get Started"
3. Enable **Email/Password** sign-in method

### Step 4: Create Firestore Database

1. Go to **Firestore Database**
2. Click "Create Database"
3. Start in **Test Mode** (for development)
4. Choose a location close to your users

### Step 5: Configure Firebase in Flutter

Install FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
```

Configure Firebase:
```bash
flutterfire configure
```

This will create `firebase_options.dart` automatically.

### Step 6: Update Security Rules

#### Firestore Rules:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only read/write their own expenses
    match /expenses/{expense} {
      allow read, write: if request.auth != null
                        && request.auth.uid == resource.data.userId;
      allow create: if request.auth != null;
    }

    // Users can read/write their own user document
    match /users/{userId} {
      allow read, write: if request.auth != null
                        && request.auth.uid == userId;
    }
  }
}
```

---

## 🎮 Running the App

### Development Mode

```bash
# Run on connected device
flutter run

# Run on specific device
flutter devices  # List available devices
flutter run -d <device_id>

# Run with hot reload (auto-reload on file changes)
flutter run --hot
```

### Build for Production

#### Android (APK)
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

#### Android (App Bundle for Play Store)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

#### iOS
```bash
flutter build ios --release
```

---

## 🎓 Key Concepts Demonstrated

### 1. **Object-Oriented Programming (OOP)**

#### Encapsulation
```dart
class ExpenseModel {
  final String _id;  // Private field
  String get id => _id;  // Public getter
}
```

#### Abstraction
```dart
abstract class BaseService {
  Future<void> initialize();
}
```

#### Inheritance
```dart
class ApiException implements Exception {
  final String message;
  ApiException(this.message);
}
```

### 2. **State Management with Provider**

```dart
// Creating ViewModel
class ExpenseViewModel extends ChangeNotifier {
  void addExpense(Expense expense) {
    // Update state
    notifyListeners();  // Notify UI
  }
}

// Providing ViewModel
ChangeNotifierProvider(
  create: (_) => ExpenseViewModel(),
)

// Consuming in UI
Consumer<ExpenseViewModel>(
  builder: (context, viewModel, child) {
    return Text('${viewModel.totalExpenses}');
  },
)
```

### 3. **Async/Await and Futures**

```dart
Future<void> signIn(String email, String password) async {
  try {
    await _firebaseService.signIn(email, password);
  } catch (e) {
    throw Exception('Login failed');
  }
}
```

### 4. **Streams for Real-time Updates**

```dart
Stream<List<ExpenseModel>> getExpensesStream(String userId) {
  return _firestore
    .collection('expenses')
    .where('userId', isEqualTo: userId)
    .snapshots()
    .map((snapshot) => /* transform data */);
}
```

### 5. **Form Validation**

```dart
String? _validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter your email';
  }
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  if (!emailRegex.hasMatch(value)) {
    return 'Please enter a valid email';
  }
  return null;
}
```

### 6. **JSON Serialization**

```dart
// To JSON
Map<String, dynamic> toJson() {
  return {
    'id': _id,
    'title': _title,
    'amount': _amount,
  };
}

// From JSON
factory ExpenseModel.fromJson(Map<String, dynamic> json) {
  return ExpenseModel(
    id: json['id'] as String,
    title: json['title'] as String,
    amount: (json['amount'] as num).toDouble(),
  );
}
```

### 7. **Error Handling**

```dart
try {
  await performOperation();
} on FirebaseAuthException catch (e) {
  throw _handleAuthException(e);
} catch (e) {
  throw Exception('Operation failed: ${e.toString()}');
}
```

---

## 💼 Interview Preparation

### Common Questions & Answers

#### Q1: Why did you choose Flutter for this project?
**A:** Flutter provides:
- Single codebase for iOS, Android, Web, and Desktop
- Hot reload for faster development
- Rich widget library for beautiful UIs
- Native performance with compiled Dart code
- Strong community and Google backing

#### Q2: Explain the MVVM pattern you used
**A:** MVVM separates:
- **Model:** Data structures (ExpenseModel, UserModel)
- **View:** UI screens that only render data
- **ViewModel:** Business logic that sits between View and Model

Benefits: Better testability, maintainability, and separation of concerns.

#### Q3: Why use Provider over other state management solutions?
**A:** Provider is:
- Recommended by Flutter team
- Simple to learn and implement
- Performance-optimized (rebuilds only listening widgets)
- Good for small to medium apps
- Built on top of InheritedWidget

Alternatives: BLoC, Riverpod, GetX, MobX

#### Q4: How does Firebase real-time sync work?
**A:** Firestore uses **streams** that push updates:
```dart
_firestore.collection('expenses')
  .snapshots()  // Returns Stream<QuerySnapshot>
  .listen((snapshot) {
    // UI updates automatically when data changes
  });
```

#### Q5: What is the purpose of async/await?
**A:**
- Handles asynchronous operations (API calls, database operations)
- `async` marks function as asynchronous
- `await` pauses execution until Future completes
- Cleaner syntax than callbacks or .then()

#### Q6: How do you handle errors in Dart?
**A:** Using try-catch blocks:
```dart
try {
  await riskyOperation();
} on SpecificException catch (e) {
  // Handle specific exception
} catch (e) {
  // Handle general exception
} finally {
  // Always executes
}
```

#### Q7: What are Widgets in Flutter?
**A:** Everything is a widget:
- **StatelessWidget:** Immutable, no internal state
- **StatefulWidget:** Mutable, has internal state
- Widgets describe UI configuration
- Flutter rebuilds widget tree when state changes

#### Q8: Explain the widget lifecycle
**A:**
- `initState()`: Called once when widget is created
- `build()`: Called every time widget needs to render
- `dispose()`: Called when widget is removed permanently

#### Q9: What is the difference between `==` and `identical()`?
**A:**
- `==` checks value equality (can be overridden)
- `identical()` checks reference equality (same object in memory)

#### Q10: How do you optimize Flutter app performance?
**A:**
- Use `const` widgets where possible
- Avoid unnecessary rebuilds with `Consumer` instead of `Provider.of`
- Use `ListView.builder` for large lists
- Implement pagination for data
- Cache network images
- Profile with Flutter DevTools

---

## 📸 Screenshots

> Add screenshots of your app here once you run it:
- Login Screen
- Signup Screen
- Home Dashboard
- Add Expense Form
- Expense List
- Category Filter

---

## 🔮 Future Enhancements

- [ ] Budget setting and alerts
- [ ] Data visualization with charts (pie charts, bar graphs)
- [ ] Export expenses to CSV/PDF
- [ ] Multi-currency support
- [ ] Recurring expenses
- [ ] Receipt image upload
- [ ] Dark mode theme
- [ ] Biometric authentication
- [ ] Expense sharing with family members
- [ ] AI-powered expense categorization
- [ ] Push notifications for budget limits

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your LinkedIn](https://linkedin.com/in/yourprofile)
- Email: your.email@example.com

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- JSONPlaceholder for REST API testing
- Material Design team for UI guidelines
- Flutter community for packages and support

---

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design](https://material.io/design)

---

<div align="center">

**Made with ❤️ using Flutter**

⭐ Star this repo if you found it helpful!

</div>
#   E x p e n s e - t r a c k e r  
 