# Complete Flutter Interview Preparation Guide
## SBFC Finance - Flutter Developer Position

---

# Table of Contents
1. [What is Flutter?](#what-is-flutter)
2. [Basic Flutter Concepts](#basic-flutter-concepts)
3. [All Important Widgets](#all-important-widgets)
4. [OOP Concepts with Examples](#oop-concepts-with-examples)
5. [MVVM Architecture](#mvvm-architecture)
6. [State Management](#state-management)
7. [Firebase Integration](#firebase-integration)
8. [REST API Integration](#rest-api-integration)
9. [Common Interview Questions](#common-interview-questions)
10. [Code Examples from Your Project](#code-examples-from-your-project)

---

# What is Flutter?

## Simple Definition
**Flutter** is Google's open-source framework for building beautiful, natively compiled applications for **mobile (Android & iOS), web, and desktop** from a **single codebase**.

## Why Flutter?
- ✅ **Single Codebase** - Write once, run on Android, iOS, Web, Desktop
- ✅ **Hot Reload** - See changes instantly without restarting
- ✅ **Fast Performance** - Compiles to native code (no JavaScript bridge)
- ✅ **Beautiful UI** - Rich set of customizable widgets
- ✅ **Growing Community** - Strong support and packages

## Flutter vs Other Frameworks

| Feature | Flutter | React Native | Native (Android/iOS) |
|---------|---------|--------------|---------------------|
| Language | Dart | JavaScript | Java/Kotlin, Swift |
| Performance | Excellent | Good | Excellent |
| Code Sharing | 100% | ~90% | 0% |
| UI Components | Custom Widgets | Native | Native |
| Hot Reload | ✅ Yes | ✅ Yes | ❌ No |
| Learning Curve | Easy | Moderate | Hard |

---

# Basic Flutter Concepts

## 1. Everything is a Widget
In Flutter, **everything you see on screen is a widget** - buttons, text, layout, animations, etc.

```dart
// Simple Example
Text('Hello World')  // Widget
Container()          // Widget
Row()               // Widget
Column()            // Widget
```

## 2. Widget Tree
Flutter builds UI as a **tree of widgets**:

```
MaterialApp
  └── Scaffold
      ├── AppBar
      │   └── Text('Title')
      └── Body
          └── Column
              ├── Text('Hello')
              └── Button('Click Me')
```

## 3. Types of Widgets

### A. Stateless Widget
**Never changes** after creation. Immutable.

```dart
class MyText extends StatelessWidget {
  const MyText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text('I never change');
  }
}
```

**When to use**: Static content like labels, icons, images.

### B. Stateful Widget
**Can change** over time. Has mutable state.

```dart
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: $count'),
        ElevatedButton(
          onPressed: () {
            setState(() {
              count++; // Changes state
            });
          },
          child: Text('Increment'),
        ),
      ],
    );
  }
}
```

**When to use**: Dynamic content like forms, counters, animations.

---

# All Important Widgets

## Layout Widgets

### 1. Container
**Most commonly used widget**. Like a box that can have size, color, padding, margin, decoration.

```dart
Container(
  width: 200,
  height: 100,
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.all(8),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(12),
  ),
  child: Text('Hello'),
)
```

### 2. Row & Column
**Arrange widgets horizontally (Row) or vertically (Column)**.

```dart
// Row - Horizontal
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Text('Left'),
    Text('Middle'),
    Text('Right'),
  ],
)

// Column - Vertical
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Top'),
    Text('Middle'),
    Text('Bottom'),
  ],
)
```

### 3. Stack
**Overlaps widgets on top of each other**.

```dart
Stack(
  children: [
    Image.network('background.jpg'),
    Positioned(
      top: 50,
      left: 50,
      child: Text('Overlay Text'),
    ),
  ],
)
```

### 4. Expanded & Flexible
**Takes available space in Row/Column**.

```dart
Row(
  children: [
    Expanded(
      flex: 2,
      child: Container(color: Colors.red),
    ),
    Expanded(
      flex: 1,
      child: Container(color: Colors.blue),
    ),
  ],
)
```

### 5. Padding & Margin
```dart
// Padding - Space inside
Padding(
  padding: EdgeInsets.all(16),
  child: Text('Padded Text'),
)

// Margin - Space outside (use Container)
Container(
  margin: EdgeInsets.only(left: 20, top: 10),
  child: Text('Margined Text'),
)
```

### 6. Center & Align
```dart
// Center - Centers child
Center(
  child: Text('Centered'),
)

// Align - Custom alignment
Align(
  alignment: Alignment.topRight,
  child: Text('Top Right'),
)
```

### 7. SizedBox
**Fixed size box or spacing**.

```dart
SizedBox(
  width: 100,
  height: 50,
  child: Text('Fixed Size'),
)

// Or for spacing
SizedBox(height: 20) // Vertical space
SizedBox(width: 20)  // Horizontal space
```

## Input Widgets

### 8. TextField & TextFormField
**Text input from user**.

```dart
TextField(
  decoration: InputDecoration(
    labelText: 'Enter Name',
    hintText: 'John Doe',
    prefixIcon: Icon(Icons.person),
    border: OutlineInputBorder(),
  ),
  onChanged: (value) {
    print('Typed: $value');
  },
)

// With validation
TextFormField(
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter something';
    }
    return null;
  },
)
```

### 9. ElevatedButton, TextButton, IconButton
**Different types of buttons**.

```dart
// Elevated Button (raised)
ElevatedButton(
  onPressed: () {
    print('Clicked!');
  },
  child: Text('Click Me'),
)

// Text Button (flat)
TextButton(
  onPressed: () {},
  child: Text('Text Button'),
)

// Icon Button
IconButton(
  icon: Icon(Icons.favorite),
  onPressed: () {},
)
```

### 10. Checkbox, Radio, Switch
**Selection widgets**.

```dart
// Checkbox
Checkbox(
  value: isChecked,
  onChanged: (value) {
    setState(() {
      isChecked = value!;
    });
  },
)

// Radio
Radio(
  value: 1,
  groupValue: selectedValue,
  onChanged: (value) {
    setState(() {
      selectedValue = value!;
    });
  },
)

// Switch
Switch(
  value: isSwitched,
  onChanged: (value) {
    setState(() {
      isSwitched = value;
    });
  },
)
```

## Display Widgets

### 11. Text & RichText
**Display text**.

```dart
// Simple Text
Text(
  'Hello Flutter',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
)

// Rich Text (multiple styles)
RichText(
  text: TextSpan(
    text: 'Hello ',
    style: TextStyle(color: Colors.black),
    children: [
      TextSpan(
        text: 'Flutter',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    ],
  ),
)
```

### 12. Image
**Display images**.

```dart
// From network
Image.network('https://example.com/image.jpg')

// From assets
Image.asset('assets/images/logo.png')

// With properties
Image.network(
  'url',
  width: 200,
  height: 200,
  fit: BoxFit.cover,
)
```

### 13. Icon
**Display Material icons**.

```dart
Icon(
  Icons.favorite,
  color: Colors.red,
  size: 30,
)
```

### 14. Card
**Material Design card**.

```dart
Card(
  elevation: 4,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Card Content'),
  ),
)
```

## Scrolling Widgets

### 15. ListView
**Scrollable list of widgets**.

```dart
// Simple ListView
ListView(
  children: [
    Text('Item 1'),
    Text('Item 2'),
    Text('Item 3'),
  ],
)

// ListView.builder (efficient for large lists)
ListView.builder(
  itemCount: 100,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text('Item $index'),
    );
  },
)
```

### 16. SingleChildScrollView
**Makes content scrollable**.

```dart
SingleChildScrollView(
  child: Column(
    children: [
      // Many widgets that might overflow
    ],
  ),
)
```

### 17. GridView
**Grid layout**.

```dart
GridView.count(
  crossAxisCount: 2, // 2 columns
  children: [
    Container(color: Colors.red),
    Container(color: Colors.blue),
    Container(color: Colors.green),
    Container(color: Colors.yellow),
  ],
)
```

## Navigation & Structure Widgets

### 18. Scaffold
**Basic Material Design structure**.

```dart
Scaffold(
  appBar: AppBar(
    title: Text('My App'),
  ),
  body: Center(
    child: Text('Content'),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: Icon(Icons.add),
  ),
  drawer: Drawer(
    child: ListView(
      children: [
        DrawerHeader(child: Text('Menu')),
        ListTile(title: Text('Item 1')),
      ],
    ),
  ),
)
```

### 19. AppBar
**Top app bar**.

```dart
AppBar(
  title: Text('Title'),
  centerTitle: true,
  actions: [
    IconButton(
      icon: Icon(Icons.search),
      onPressed: () {},
    ),
  ],
)
```

### 20. BottomNavigationBar
**Bottom navigation**.

```dart
BottomNavigationBar(
  currentIndex: selectedIndex,
  onTap: (index) {
    setState(() {
      selectedIndex = index;
    });
  },
  items: [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.search),
      label: 'Search',
    ),
  ],
)
```

## Interactive Widgets

### 21. InkWell & GestureDetector
**Make widgets tappable**.

```dart
// InkWell (with ripple effect)
InkWell(
  onTap: () {
    print('Tapped!');
  },
  child: Container(
    padding: EdgeInsets.all(16),
    child: Text('Tap Me'),
  ),
)

// GestureDetector (more gestures)
GestureDetector(
  onTap: () {},
  onDoubleTap: () {},
  onLongPress: () {},
  child: Text('Detect Gestures'),
)
```

### 22. Dismissible
**Swipe to dismiss**.

```dart
Dismissible(
  key: Key('item'),
  onDismissed: (direction) {
    print('Swiped away!');
  },
  background: Container(color: Colors.red),
  child: ListTile(
    title: Text('Swipe me'),
  ),
)
```

## Dialog & Popup Widgets

### 23. AlertDialog
**Show alert dialogs**.

```dart
showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text('Alert'),
    content: Text('This is an alert message'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('OK'),
      ),
    ],
  ),
)
```

### 24. SnackBar
**Show temporary message at bottom**.

```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Action completed!'),
    duration: Duration(seconds: 2),
    action: SnackBarAction(
      label: 'UNDO',
      onPressed: () {},
    ),
  ),
)
```

### 25. BottomSheet
**Show bottom sheet**.

```dart
showModalBottomSheet(
  context: context,
  builder: (context) => Container(
    height: 200,
    child: Center(
      child: Text('Bottom Sheet'),
    ),
  ),
)
```

---

# OOP Concepts with Examples

## 1. Class & Object

### What is it?
**Class** = Blueprint (design)
**Object** = Actual thing created from blueprint

```dart
// Class (Blueprint)
class Car {
  String brand;
  String model;
  int year;

  Car(this.brand, this.model, this.year);

  void drive() {
    print('$brand $model is driving!');
  }
}

// Objects (Actual cars)
void main() {
  Car car1 = Car('Toyota', 'Camry', 2023);
  Car car2 = Car('Honda', 'Civic', 2022);

  car1.drive(); // Toyota Camry is driving!
  car2.drive(); // Honda Civic is driving!
}
```

### Example from Your Project:
```dart
class ExpenseModel {
  String id;
  String title;
  double amount;
  ExpenseCategory category;
  DateTime date;
  String userId;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.userId,
  });
}

// Creating objects
ExpenseModel expense1 = ExpenseModel(
  id: '1',
  title: 'Lunch',
  amount: 250.0,
  category: ExpenseCategory.food,
  date: DateTime.now(),
  userId: 'user123',
);
```

## 2. Encapsulation

### What is it?
**Hiding internal details** and exposing only what's necessary. Using **private** variables (with `_`).

```dart
class BankAccount {
  String _accountNumber; // Private (underscore)
  double _balance;       // Private

  BankAccount(this._accountNumber, this._balance);

  // Public getter
  double get balance => _balance;

  // Public method to deposit
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('Deposited: $amount');
    }
  }

  // Public method to withdraw
  bool withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
      return true;
    }
    return false;
  }
}

void main() {
  BankAccount account = BankAccount('12345', 1000);

  // Can't access directly: account._balance (ERROR!)
  print(account.balance);  // OK - using getter

  account.deposit(500);
  account.withdraw(200);
}
```

**Why use it?**
- ✅ Protects data from invalid changes
- ✅ Hides complexity
- ✅ Easier to maintain

### Example from Your Project:
```dart
class ExpenseViewModel extends ChangeNotifier {
  // Private variables
  List<ExpenseModel> _expenses = [];
  bool _isLoading = false;

  // Public getters
  List<ExpenseModel> get expenses => _expenses;
  bool get isLoading => _isLoading;

  // Public methods to modify private data
  Future<void> addExpense(ExpenseModel expense) async {
    _setLoading(true);
    await _firebaseService.addExpense(expense);
    _setLoading(false);
  }

  // Private helper method
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
```

## 3. Inheritance

### What is it?
**Child class inherits** properties and methods from **parent class**. Use `extends` keyword.

```dart
// Parent class
class Animal {
  String name;

  Animal(this.name);

  void eat() {
    print('$name is eating');
  }

  void sleep() {
    print('$name is sleeping');
  }
}

// Child class inherits from Animal
class Dog extends Animal {
  Dog(String name) : super(name); // Call parent constructor

  void bark() {
    print('$name says: Woof!');
  }
}

class Cat extends Animal {
  Cat(String name) : super(name);

  void meow() {
    print('$name says: Meow!');
  }
}

void main() {
  Dog dog = Dog('Buddy');
  dog.eat();   // Inherited from Animal
  dog.sleep(); // Inherited from Animal
  dog.bark();  // Dog's own method

  Cat cat = Cat('Whiskers');
  cat.eat();   // Inherited from Animal
  cat.meow();  // Cat's own method
}
```

**Benefits:**
- ✅ Code reuse
- ✅ Avoid duplication
- ✅ Easy to extend

### Example from Your Project:
```dart
// Parent
class StatelessWidget extends Widget {
  // Common widget functionality
}

// Child - inherits from StatelessWidget
class MyCustomWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Hello');
  }
}

// Your expense card inherits
class ExpenseCard extends StatelessWidget {
  final ExpenseModel expense;

  const ExpenseCard({required this.expense});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(expense.title),
        subtitle: Text(expense.amount.toString()),
      ),
    );
  }
}
```

## 4. Polymorphism

### What is it?
**Same method name, different behavior** in parent and child classes. Use `@override`.

```dart
class Shape {
  void draw() {
    print('Drawing a shape');
  }

  double area() => 0;
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  void draw() {
    print('Drawing a circle');
  }

  @override
  double area() => 3.14 * radius * radius;
}

class Rectangle extends Shape {
  double width, height;

  Rectangle(this.width, this.height);

  @override
  void draw() {
    print('Drawing a rectangle');
  }

  @override
  double area() => width * height;
}

void main() {
  Shape shape1 = Circle(5);
  Shape shape2 = Rectangle(4, 6);

  shape1.draw();  // Drawing a circle
  shape2.draw();  // Drawing a rectangle

  print(shape1.area()); // 78.5
  print(shape2.area()); // 24
}
```

**Benefits:**
- ✅ Flexibility
- ✅ Same interface, different implementations

### Example from Your Project:
```dart
// All ViewModels override notifyListeners
class ChangeNotifier {
  void notifyListeners() {
    // Base implementation
  }
}

class ExpenseViewModel extends ChangeNotifier {
  void addExpense(ExpenseModel expense) {
    // Add logic
    notifyListeners(); // Overridden behavior
  }
}

class AuthViewModel extends ChangeNotifier {
  void signIn(String email, String password) {
    // Sign in logic
    notifyListeners(); // Same method, different context
  }
}
```

## 5. Abstraction

### What is it?
**Hiding implementation details**, showing only essential features. Use `abstract` classes or `interfaces`.

```dart
// Abstract class (can't create objects)
abstract class Payment {
  void processPayment(double amount); // Abstract method

  void printReceipt() { // Concrete method
    print('Payment receipt');
  }
}

// Implementing abstract class
class CreditCardPayment extends Payment {
  @override
  void processPayment(double amount) {
    print('Processing credit card payment: ₹$amount');
    // Credit card specific logic
  }
}

class UpiPayment extends Payment {
  @override
  void processPayment(double amount) {
    print('Processing UPI payment: ₹$amount');
    // UPI specific logic
  }
}

void main() {
  Payment payment1 = CreditCardPayment();
  Payment payment2 = UpiPayment();

  payment1.processPayment(500);
  payment2.processPayment(300);

  // Can't do: Payment payment = Payment(); (ERROR!)
}
```

**Benefits:**
- ✅ Forces consistent interface
- ✅ Hides complexity

### Example from Your Project:
```dart
// Firebase service abstracts complexity
abstract class DatabaseService {
  Future<void> addExpense(ExpenseModel expense);
  Future<void> deleteExpense(String id);
  Stream<List<ExpenseModel>> getExpensesStream(String userId);
}

class FirebaseService implements DatabaseService {
  @override
  Future<void> addExpense(ExpenseModel expense) async {
    // Complex Firebase logic hidden
    await FirebaseFirestore.instance
        .collection('expenses')
        .add(expense.toMap());
  }

  // Other implementations...
}

// ViewModels use simple interface
class ExpenseViewModel {
  final DatabaseService _service = FirebaseService();

  void addExpense(ExpenseModel expense) {
    _service.addExpense(expense); // Simple call, complex logic hidden
  }
}
```

## OOP Principles Summary

| Concept | What | Why | Example |
|---------|------|-----|---------|
| **Encapsulation** | Hide data, expose methods | Protect data | Private variables with getters |
| **Inheritance** | Child gets parent features | Reuse code | Dog extends Animal |
| **Polymorphism** | Same name, different behavior | Flexibility | Override methods |
| **Abstraction** | Hide complexity | Simplify interface | Abstract classes |

---

# MVVM Architecture

## What is MVVM?

**MVVM** = **Model - View - ViewModel**

It's a design pattern that **separates** your app into 3 layers:

```
┌─────────────────────────────────────┐
│           VIEW (UI)                  │
│  (Screens, Widgets, User Interface) │
└──────────────┬──────────────────────┘
               │ Updates UI
               │ User Actions
┌──────────────▼──────────────────────┐
│        VIEW MODEL                    │
│  (Business Logic, State Management) │
└──────────────┬──────────────────────┘
               │ Data Operations
               │ Gets/Sends Data
┌──────────────▼──────────────────────┐
│           MODEL                      │
│  (Data, Firebase, API, Database)    │
└─────────────────────────────────────┘
```

## 1. Model
**What data looks like**. Just classes with properties.

```dart
class ExpenseModel {
  String id;
  String title;
  double amount;
  ExpenseCategory category;
  DateTime date;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  // Convert to JSON for Firebase
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category.value,
      'date': date.toIso8601String(),
    };
  }

  // Create from JSON
  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      category: ExpenseCategory.values.firstWhere(
        (c) => c.value == map['category'],
      ),
      date: DateTime.parse(map['date']),
    );
  }
}
```

## 2. View
**What user sees**. UI screens and widgets.

```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ExpenseViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(title: Text('Expenses')),
          body: ListView.builder(
            itemCount: viewModel.expenses.length,
            itemBuilder: (context, index) {
              final expense = viewModel.expenses[index];
              return ListTile(
                title: Text(expense.title),
                subtitle: Text('₹${expense.amount}'),
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              // Add expense
              viewModel.addExpense(ExpenseModel(...));
            },
            child: Icon(Icons.add),
          ),
        );
      },
    );
  }
}
```

## 3. ViewModel
**Bridge between Model and View**. Contains business logic.

```dart
class ExpenseViewModel extends ChangeNotifier {
  // Private state
  List<ExpenseModel> _expenses = [];
  bool _isLoading = false;

  // Services
  final FirebaseService _firebaseService = FirebaseService();

  // Public getters
  List<ExpenseModel> get expenses => _expenses;
  bool get isLoading => _isLoading;

  // Computed properties
  double get totalExpenses {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Load data
  void loadExpenses(String userId) {
    _setLoading(true);

    _firebaseService.getExpensesStream(userId).listen((expenses) {
      _expenses = expenses;
      _setLoading(false);
      notifyListeners(); // Update UI
    });
  }

  // Add expense
  Future<void> addExpense(ExpenseModel expense) async {
    _setLoading(true);
    await _firebaseService.addExpense(expense);
    _setLoading(false);
  }

  // Delete expense
  Future<void> deleteExpense(String id) async {
    await _firebaseService.deleteExpense(id);
    notifyListeners();
  }

  // Private helper
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
```

## Why Use MVVM?

### ✅ Benefits:

1. **Separation of Concerns**
   - UI code separate from business logic
   - Easy to understand and maintain

2. **Testability**
   - Can test ViewModels without UI
   - Mock services easily

3. **Reusability**
   - ViewModels can be reused
   - Same logic for different UIs

4. **Team Collaboration**
   - Designers work on Views
   - Developers work on ViewModels

5. **Scalability**
   - Easy to add new features
   - Changes don't break other parts

### ❌ Without MVVM:
```dart
// Bad: Everything mixed together
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Expense> expenses = [];

  @override
  void initState() {
    super.initState();
    // Firebase code in UI! BAD!
    FirebaseFirestore.instance
        .collection('expenses')
        .snapshots()
        .listen((snapshot) {
      setState(() {
        expenses = snapshot.docs
            .map((doc) => Expense.fromMap(doc.data()))
            .toList();
      });
    });
  }

  void addExpense(Expense expense) {
    // More Firebase code in UI! BAD!
    FirebaseFirestore.instance
        .collection('expenses')
        .add(expense.toMap());
  }

  @override
  Widget build(BuildContext context) {
    // UI code
    return ListView.builder(...);
  }
}
```

### ✅ With MVVM:
```dart
// Good: Separated concerns

// View - Only UI
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ExpenseViewModel>(
      builder: (context, viewModel, child) {
        return ListView.builder(
          itemCount: viewModel.expenses.length,
          itemBuilder: (context, index) {
            return ExpenseCard(expense: viewModel.expenses[index]);
          },
        );
      },
    );
  }
}

// ViewModel - Only business logic
class ExpenseViewModel extends ChangeNotifier {
  void loadExpenses() {
    _firebaseService.getExpenses().then((expenses) {
      _expenses = expenses;
      notifyListeners();
    });
  }
}

// Service - Only data operations
class FirebaseService {
  Future<List<Expense>> getExpenses() async {
    // Firebase logic here
  }
}
```

## MVVM in Your Project

```
lib/
├── models/           # DATA MODELS
│   ├── expense_model.dart
│   ├── user_model.dart
│   └── currency_model.dart
│
├── viewmodels/       # BUSINESS LOGIC
│   ├── expense_viewmodel.dart
│   ├── auth_viewmodel.dart
│   └── settings_viewmodel.dart
│
├── views/            # UI SCREENS
│   ├── home/
│   │   └── home_screen.dart
│   ├── expense/
│   │   ├── add_expense_screen.dart
│   │   └── expense_list_screen.dart
│   └── auth/
│       ├── login_screen.dart
│       └── signup_screen.dart
│
└── services/         # EXTERNAL INTERACTIONS
    ├── firebase_service.dart
    └── api_service.dart
```

---

# State Management

## What is State Management?

**State** = Data that can change over time (e.g., user input, loaded data, UI flags)

**State Management** = How you handle and update this changing data across your app

## Problem Without State Management

```dart
// Screen A
class ScreenA extends StatefulWidget {
  @override
  _ScreenAState createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> {
  int counter = 0; // State here

  @override
  Widget build(BuildContext context) {
    return Text('Counter: $counter');
  }
}

// Screen B needs same counter
// How do you share? 🤔
class ScreenB extends StatefulWidget {
  // Can't access ScreenA's counter!
}
```

## Solution: Provider (State Management)

### What is Provider?

**Provider** is Flutter's recommended state management solution. It's like a **global store** that any widget can access.

```dart
// 1. Create ViewModel with ChangeNotifier
class CounterViewModel extends ChangeNotifier {
  int _counter = 0;

  int get counter => _counter;

  void increment() {
    _counter++;
    notifyListeners(); // Tell everyone counter changed!
  }
}

// 2. Provide it at top level
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterViewModel(),
      child: MyApp(),
    ),
  );
}

// 3. Use it anywhere in app
class ScreenA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<CounterViewModel>(
      builder: (context, viewModel, child) {
        return Text('Counter: ${viewModel.counter}');
      },
    );
  }
}

class ScreenB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<CounterViewModel>(
      builder: (context, viewModel, child) {
        return ElevatedButton(
          onPressed: viewModel.increment,
          child: Text('Increment'),
        );
      },
    );
  }
}
```

## Provider vs Other Solutions

| Solution | Complexity | Use Case |
|----------|-----------|----------|
| **Provider** | Simple | Most apps (Recommended) |
| **Riverpod** | Medium | Type-safe Provider |
| **Bloc** | Complex | Large teams, strict architecture |
| **GetX** | Simple | Quick apps (not recommended) |
| **setState** | Very Simple | Single screen only |

## Provider Example from Your Project

```dart
// main.dart - Provide multiple ViewModels
void main() async {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => ExpenseViewModel()),
        ChangeNotifierProvider(create: (_) => SettingsViewModel()),
      ],
      child: MyApp(),
    ),
  );
}

// home_screen.dart - Consume multiple ViewModels
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer3<AuthViewModel, ExpenseViewModel, SettingsViewModel>(
      builder: (context, auth, expense, settings, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Expenses'),
            actions: [
              IconButton(
                icon: Icon(Icons.logout),
                onPressed: auth.signOut,
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: expense.expenses.length,
            itemBuilder: (context, index) {
              final exp = expense.expenses[index];
              return ListTile(
                title: Text(exp.title),
                subtitle: Text(
                  '${settings.selectedCurrency.symbol}${exp.amount}',
                ),
              );
            },
          ),
        );
      },
    );
  }
}
```

## Key Provider Concepts

### 1. ChangeNotifier
Base class for ViewModels. Call `notifyListeners()` when state changes.

```dart
class MyViewModel extends ChangeNotifier {
  String _data = '';

  String get data => _data;

  void updateData(String newData) {
    _data = newData;
    notifyListeners(); // Rebuild all listeners
  }
}
```

### 2. Consumer
Widget that listens to ViewModel changes and rebuilds.

```dart
Consumer<MyViewModel>(
  builder: (context, viewModel, child) {
    return Text(viewModel.data);
  },
)
```

### 3. Provider.of
Direct access to ViewModel (doesn't rebuild).

```dart
final viewModel = Provider.of<MyViewModel>(context, listen: false);
viewModel.updateData('new data');
```

### 4. context.read & context.watch
Modern Provider syntax.

```dart
// Read (doesn't rebuild)
context.read<MyViewModel>().updateData('new');

// Watch (rebuilds on change)
final data = context.watch<MyViewModel>().data;
```

---

# Firebase Integration

## What is Firebase?

**Firebase** is Google's platform for building mobile and web apps. Provides:
- 🔐 **Authentication** - User sign-in
- 💾 **Firestore** - Cloud database
- 📦 **Storage** - File storage
- 📱 **Messaging** - Push notifications
- 📊 **Analytics** - Track user behavior

## Setup Steps

### 1. Create Firebase Project
1. Go to https://console.firebase.google.com/
2. Click "Add Project"
3. Enter project name: "expense-tracker"
4. Enable Google Analytics (optional)
5. Click "Create Project"

### 2. Add Flutter App
1. Click "Add App" → Flutter icon
2. Follow instructions to install FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

### 3. Add Dependencies
```yaml
# pubspec.yaml
dependencies:
  firebase_core: ^2.24.0        # Core Firebase
  firebase_auth: ^4.16.0        # Authentication
  cloud_firestore: ^4.14.0      # Database
  firebase_storage: ^11.6.0     # File storage
  firebase_messaging: ^14.7.0   # Push notifications
```

### 4. Initialize Firebase
```dart
// main.dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}
```

## Firebase Authentication

### Sign Up
```dart
Future<void> signUp(String email, String password) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    User? user = userCredential.user;
    print('Signed up: ${user?.email}');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      print('Password is too weak');
    } else if (e.code == 'email-already-in-use') {
      print('Email already exists');
    }
  }
}
```

### Sign In
```dart
Future<void> signIn(String email, String password) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    User? user = userCredential.user;
    print('Signed in: ${user?.email}');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      print('No user found for that email');
    } else if (e.code == 'wrong-password') {
      print('Wrong password');
    }
  }
}
```

### Sign Out
```dart
Future<void> signOut() async {
  await FirebaseAuth.instance.signOut();
}
```

### Check Auth State
```dart
Stream<User?> get authStateChanges {
  return FirebaseAuth.instance.authStateChanges();
}

// Listen to auth changes
authStateChanges.listen((User? user) {
  if (user == null) {
    print('User is signed out');
  } else {
    print('User is signed in: ${user.email}');
  }
});
```

## Cloud Firestore (Database)

### Database Structure
```
Firestore
└── expenses (collection)
    ├── doc1
    │   ├── id: "123"
    │   ├── title: "Lunch"
    │   ├── amount: 250
    │   ├── category: "food"
    │   ├── date: Timestamp
    │   └── userId: "user_abc"
    ├── doc2
    │   ├── id: "456"
    │   ├── title: "Taxi"
    │   └── ...
    └── ...
```

### Add Data
```dart
Future<void> addExpense(ExpenseModel expense) async {
  await FirebaseFirestore.instance
      .collection('expenses')
      .add({
    'title': expense.title,
    'amount': expense.amount,
    'category': expense.category.value,
    'date': Timestamp.fromDate(expense.date),
    'userId': expense.userId,
  });
}
```

### Get Data (One Time)
```dart
Future<List<ExpenseModel>> getExpenses(String userId) async {
  QuerySnapshot snapshot = await FirebaseFirestore.instance
      .collection('expenses')
      .where('userId', isEqualTo: userId)
      .get();

  return snapshot.docs.map((doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ExpenseModel.fromMap(data);
  }).toList();
}
```

### Get Data (Real-time)
```dart
Stream<List<ExpenseModel>> getExpensesStream(String userId) {
  return FirebaseFirestore.instance
      .collection('expenses')
      .where('userId', isEqualTo: userId)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) {
      return ExpenseModel.fromFirestore(doc);
    }).toList();
  });
}

// Use in ViewModel
void loadExpenses(String userId) {
  _firebaseService.getExpensesStream(userId).listen((expenses) {
    _expenses = expenses;
    notifyListeners();
  });
}
```

### Update Data
```dart
Future<void> updateExpense(ExpenseModel expense) async {
  await FirebaseFirestore.instance
      .collection('expenses')
      .doc(expense.id)
      .update({
    'title': expense.title,
    'amount': expense.amount,
    'category': expense.category.value,
    'date': Timestamp.fromDate(expense.date),
  });
}
```

### Delete Data
```dart
Future<void> deleteExpense(String expenseId) async {
  await FirebaseFirestore.instance
      .collection('expenses')
      .doc(expenseId)
      .delete();
}
```

## Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Only authenticated users
    match /expenses/{expense} {
      allow read, write: if request.auth != null
                      && request.auth.uid == resource.data.userId;
      allow create: if request.auth != null;
    }

    match /users/{userId} {
      allow read, write: if request.auth != null
                      && request.auth.uid == userId;
    }
  }
}
```

---

# REST API Integration

## What is REST API?

**REST** = Representational State Transfer

It's a way for apps to **communicate over the internet** using HTTP requests.

### HTTP Methods:
- **GET** - Retrieve data
- **POST** - Create new data
- **PUT** - Update data
- **DELETE** - Delete data

## Setup

### 1. Add Package
```yaml
# pubspec.yaml
dependencies:
  http: ^1.1.0
```

### 2. Import
```dart
import 'package:http/http.dart' as http;
import 'dart:convert';
```

## GET Request

```dart
Future<List<Post>> fetchPosts() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
  );

  if (response.statusCode == 200) {
    // Success
    List<dynamic> jsonData = json.decode(response.body);
    return jsonData.map((json) => Post.fromJson(json)).toList();
  } else {
    // Error
    throw Exception('Failed to load posts');
  }
}
```

## POST Request

```dart
Future<Post> createPost(Post post) async {
  final response = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: json.encode({
      'title': post.title,
      'body': post.body,
      'userId': post.userId,
    }),
  );

  if (response.statusCode == 201) {
    return Post.fromJson(json.decode(response.body));
  } else {
    throw Exception('Failed to create post');
  }
}
```

## Complete API Service Example

```dart
class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  // GET - Fetch all posts
  Future<List<Post>> getPosts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/posts'),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
      rethrow;
    }
  }

  // GET - Fetch single post
  Future<Post> getPost(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/posts/$id'),
    );

    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Post not found');
    }
  }

  // POST - Create post
  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse('$baseUrl/posts'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(post.toJson()),
    );

    if (response.statusCode == 201) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create');
    }
  }

  // PUT - Update post
  Future<Post> updatePost(int id, Post post) async {
    final response = await http.put(
      Uri.parse('$baseUrl/posts/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(post.toJson()),
    );

    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update');
    }
  }

  // DELETE - Delete post
  Future<void> deletePost(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/posts/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete');
    }
  }
}
```

## Model for API Response

```dart
class Post {
  int id;
  String title;
  String body;
  int userId;

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });

  // From JSON
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      userId: json['userId'] ?? 0,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'userId': userId,
    };
  }
}
```

## Using in ViewModel

```dart
class PostViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Post> _posts = [];
  bool _isLoading = false;

  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;

  Future<void> loadPosts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _posts = await _apiService.getPosts();
    } catch (e) {
      print('Error loading posts: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> createPost(Post post) async {
    try {
      final newPost = await _apiService.createPost(post);
      _posts.add(newPost);
      notifyListeners();
    } catch (e) {
      print('Error creating post: $e');
    }
  }
}
```

## Error Handling Best Practices

```dart
Future<List<Post>> fetchPosts() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/posts'),
    ).timeout(Duration(seconds: 10)); // Timeout

    if (response.statusCode == 200) {
      return parsePostsJson(response.body);
    } else if (response.statusCode == 404) {
      throw Exception('Resource not found');
    } else if (response.statusCode == 500) {
      throw Exception('Server error');
    } else {
      throw Exception('Unknown error: ${response.statusCode}');
    }
  } on TimeoutException {
    throw Exception('Request timeout');
  } on SocketException {
    throw Exception('No internet connection');
  } catch (e) {
    throw Exception('Error: $e');
  }
}
```

---

# Common Interview Questions

## Flutter Basics

### Q1: What is Flutter?
**A**: Flutter is Google's open-source UI framework for building natively compiled applications for mobile, web, and desktop from a single codebase using the Dart language.

### Q2: What is a Widget?
**A**: Everything in Flutter is a widget. Widgets are the building blocks of UI - buttons, text, layouts, etc. They describe what the UI should look like.

### Q3: Difference between Stateless and Stateful Widget?
**A**:
- **Stateless**: Never changes after creation (immutable). Example: Text, Icon
- **Stateful**: Can change over time (mutable). Has state that can be updated. Example: Checkbox, TextField

### Q4: What is setState()?
**A**: `setState()` tells Flutter to rebuild the widget because its state changed. Used in StatefulWidget.

```dart
void increment() {
  setState(() {
    count++; // State changes
  });
}
```

### Q5: What is BuildContext?
**A**: It's a reference to the location of a widget in the widget tree. Used to access theme, navigator, media query, etc.

### Q6: Hot Reload vs Hot Restart?
**A**:
- **Hot Reload**: Updates code without losing state (fast, keeps data)
- **Hot Restart**: Restarts app from scratch (slower, loses data)

### Q7: Explain Widget Lifecycle
**A**: For StatefulWidget:
1. `createState()` - Creates state
2. `initState()` - Called once when created
3. `build()` - Builds UI (called multiple times)
4. `setState()` - Triggers rebuild
5. `dispose()` - Cleanup (called when removed)

### Q8: What is Scaffold?
**A**: Basic Material Design structure with appBar, body, floatingActionButton, drawer, bottomNavigationBar.

### Q9: Difference between Container and SizedBox?
**A**:
- **Container**: Can have decoration, padding, margin, color
- **SizedBox**: Only for size (simpler, lighter)

### Q10: What are Keys in Flutter?
**A**: Keys help Flutter identify which widgets changed in the tree. Used in lists, forms, animations.

```dart
ListView.builder(
  itemBuilder: (context, index) {
    return ListTile(key: Key('item_$index')); // Unique key
  },
)
```

## State Management

### Q11: What is State Management?
**A**: Managing how data flows and updates across your app. Ensures UI reflects current data.

### Q12: Why Provider over setState?
**A**:
- setState only works in one widget
- Provider shares state across multiple screens
- Better separation of UI and logic
- Easier to test

### Q13: Explain Provider
**A**: Provider is a state management solution that:
- Stores data at top level
- Any widget can access this data
- Automatically updates UI when data changes

### Q14: What is ChangeNotifier?
**A**: Base class for ViewModels. Call `notifyListeners()` to notify all listeners (widgets) to rebuild.

### Q15: Difference between Provider.of and Consumer?
**A**:
- **Provider.of**: Direct access, doesn't rebuild automatically
- **Consumer**: Rebuilds automatically when data changes

## Architecture

### Q16: What is MVVM?
**A**: MVVM (Model-View-ViewModel) is a design pattern:
- **Model**: Data classes
- **View**: UI screens
- **ViewModel**: Business logic, connects Model and View

### Q17: Benefits of MVVM?
**A**:
- Separation of concerns
- Testable code
- Reusable components
- Team collaboration
- Scalable

### Q18: What is Dependency Injection?
**A**: Providing dependencies (like services) from outside instead of creating inside. Makes code testable.

```dart
// Bad
class ViewModel {
  final service = FirebaseService(); // Created inside
}

// Good
class ViewModel {
  final FirebaseService service;
  ViewModel(this.service); // Injected from outside
}
```

## OOP

### Q19: What is Encapsulation?
**A**: Hiding internal details, exposing only necessary parts. Use private variables with `_`.

### Q20: What is Inheritance?
**A**: Child class gets features from parent class using `extends`.

### Q21: What is Polymorphism?
**A**: Same method name, different behavior in parent and child. Use `@override`.

### Q22: What is Abstraction?
**A**: Hiding complexity, showing only essential features. Use `abstract` classes.

## Firebase

### Q23: What is Firebase?
**A**: Google's platform for building apps. Provides Auth, Database (Firestore), Storage, Messaging, Analytics.

### Q24: Difference between Firestore and Realtime Database?
**A**:
- **Firestore**: Document-based, better queries, offline support
- **Realtime Database**: JSON tree, simpler, cheaper

### Q25: What are Firestore Security Rules?
**A**: Server-side rules that control who can read/write data. Based on authentication and conditions.

### Q26: How to handle Firebase Auth errors?
**A**: Use try-catch with FirebaseAuthException:

```dart
try {
  await FirebaseAuth.instance.signInWithEmailAndPassword(...);
} on FirebaseAuthException catch (e) {
  if (e.code == 'user-not-found') {
    print('No user found');
  } else if (e.code == 'wrong-password') {
    print('Wrong password');
  }
}
```

## API Integration

### Q27: What is REST API?
**A**: Way for apps to communicate over internet using HTTP methods (GET, POST, PUT, DELETE).

### Q28: How to make HTTP requests in Flutter?
**A**: Use `http` package:

```dart
final response = await http.get(Uri.parse('url'));
if (response.statusCode == 200) {
  var data = json.decode(response.body);
}
```

### Q29: How to handle API errors?
**A**: Use try-catch with specific exceptions:

```dart
try {
  final response = await http.get(url).timeout(Duration(seconds: 10));
  // Handle response
} on TimeoutException {
  print('Timeout');
} on SocketException {
  print('No internet');
} catch (e) {
  print('Error: $e');
}
```

### Q30: What is JSON parsing?
**A**: Converting JSON string to Dart objects:

```dart
// JSON to Dart
Map<String, dynamic> json = json.decode(response.body);
User user = User.fromJson(json);

// Dart to JSON
String jsonString = json.encode(user.toJson());
```

## Git & Version Control

### Q31: What is Git?
**A**: Version control system to track code changes and collaborate with team.

### Q32: Basic Git commands?
**A**:
```bash
git init          # Initialize repo
git add .         # Stage changes
git commit -m ""  # Commit changes
git push          # Upload to remote
git pull          # Download from remote
git branch        # List branches
git checkout -b   # Create new branch
```

### Q33: What is .gitignore?
**A**: File that tells Git which files/folders to ignore (not track). Example: `build/`, `*.log`

## Testing

### Q34: Types of testing in Flutter?
**A**:
- **Unit Test**: Test individual functions/classes
- **Widget Test**: Test single widgets
- **Integration Test**: Test complete app flow

### Q35: How to write a unit test?
**A**:
```dart
test('Adding expense increases total', () {
  final viewModel = ExpenseViewModel();
  viewModel.addExpense(Expense(amount: 100));
  expect(viewModel.total, 100);
});
```

## Performance

### Q36: How to improve Flutter app performance?
**A**:
- Use const constructors
- Avoid rebuilding entire tree (use keys)
- Use ListView.builder for long lists
- Optimize images (compress, cache)
- Remove debug prints in production

### Q37: What is const constructor?
**A**: Creates compile-time constant widget. Doesn't rebuild when parent rebuilds.

```dart
const Text('Hello') // Won't rebuild
Text('Hello')       // Will rebuild
```

### Q38: What is ListView.builder advantage?
**A**: Lazily builds items as they appear on screen. Better performance for long lists than ListView with all children.

## Behavioral Questions

### Q39: Why do you want to work here?
**A**: "I'm excited about SBFC's mission to provide financial services to small businesses. I'm passionate about building mobile apps that solve real problems, and this role offers opportunity to work with modern tech stack while making meaningful impact."

### Q40: Tell me about a challenging bug you fixed?
**A**: "In my expense tracker project, expenses weren't showing due to Firestore composite index requirements. I debugged by adding comprehensive logging, identified the issue with query structure, and solved it by fetching data without orderBy and sorting in memory. This taught me to understand database limitations and find creative solutions."

---

# Code Examples from Your Project

## Example 1: Complete MVVM Flow

### Model
```dart
class ExpenseModel {
  final String id;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;
  final String userId;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.userId,
  });

  // Firestore conversion
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category.value,
      'date': Timestamp.fromDate(date),
      'userId': userId,
    };
  }

  factory ExpenseModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ExpenseModel(
      id: doc.id,
      title: data['title'] ?? '',
      amount: (data['amount'] ?? 0).toDouble(),
      category: ExpenseCategory.values.firstWhere(
        (c) => c.value == data['category'],
        orElse: () => ExpenseCategory.other,
      ),
      date: (data['date'] as Timestamp).toDate(),
      userId: data['userId'] ?? '',
    );
  }
}
```

### ViewModel
```dart
class ExpenseViewModel extends ChangeNotifier {
  // Private state
  List<ExpenseModel> _expenses = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Services
  final FirebaseService _firebaseService = FirebaseService();

  // Public getters
  List<ExpenseModel> get expenses => _expenses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Computed properties
  double get totalExpenses {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  // Load expenses with real-time updates
  void loadExpenses(String userId) {
    _setLoading(true);

    _firebaseService.getExpensesStream(userId).listen(
      (expenses) {
        _expenses = expenses;
        _setLoading(false);
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        _setLoading(false);
        notifyListeners();
      },
    );
  }

  // Add expense
  Future<void> addExpense(ExpenseModel expense) async {
    try {
      _setLoading(true);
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
      await _firebaseService.deleteExpense(expenseId);
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    }
  }

  // Private helper
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
```

### Service
```dart
class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _expensesCollection = 'expenses';

  // Real-time stream
  Stream<List<ExpenseModel>> getExpensesStream(String userId) {
    return _firestore
        .collection(_expensesCollection)
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final expenses = snapshot.docs
          .map((doc) => ExpenseModel.fromFirestore(doc))
          .toList();

      // Sort in memory (avoids composite index)
      expenses.sort((a, b) => b.date.compareTo(a.date));
      return expenses;
    });
  }

  // Add expense
  Future<void> addExpense(ExpenseModel expense) async {
    await _firestore
        .collection(_expensesCollection)
        .add(expense.toMap());
  }

  // Delete expense
  Future<void> deleteExpense(String expenseId) async {
    await _firestore
        .collection(_expensesCollection)
        .doc(expenseId)
        .delete();
  }
}
```

### View
```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ExpenseViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Expenses'),
            actions: [
              IconButton(
                icon: Icon(Icons.settings),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SettingsScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          body: viewModel.isLoading
              ? Center(child: CircularProgressIndicator())
              : viewModel.expenses.isEmpty
                  ? Center(child: Text('No expenses'))
                  : ListView.builder(
                      itemCount: viewModel.expenses.length,
                      itemBuilder: (context, index) {
                        final expense = viewModel.expenses[index];
                        return ExpenseCard(
                          expense: expense,
                          onDelete: () async {
                            await viewModel.deleteExpense(expense.id);
                          },
                        );
                      },
                    ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddExpenseScreen(),
                ),
              );
            },
            child: Icon(Icons.add),
          ),
        );
      },
    );
  }
}
```

## Example 2: Form Validation

```dart
class AddExpenseScreen extends StatefulWidget {
  @override
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  String? _validateTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a title';
    }
    if (value.length < 3) {
      return 'Title must be at least 3 characters';
    }
    return null;
  }

  String? _validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an amount';
    }
    final amount = double.tryParse(value);
    if (amount == null) {
      return 'Please enter a valid number';
    }
    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }
    return null;
  }

  Future<void> _handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      final viewModel = context.read<ExpenseViewModel>();
      final authViewModel = context.read<AuthViewModel>();

      final expense = ExpenseModel(
        id: '',
        title: _titleController.text,
        amount: double.parse(_amountController.text),
        category: ExpenseCategory.food,
        date: DateTime.now(),
        userId: authViewModel.currentUser!.uid,
      );

      try {
        await viewModel.addExpense(expense);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Expense added!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Expense')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: _validateTitle,
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Amount',
                  border: OutlineInputBorder(),
                ),
                validator: _validateAmount,
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: _handleSubmit,
                child: Text('Add Expense'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

# Interview Tips

## Before Interview

✅ **Practice Your Project Demo**
- Run through the app multiple times
- Prepare to explain each feature
- Have the code open to show specific parts

✅ **Review These Topics**
- Flutter basics (widgets, state)
- OOP concepts (with examples)
- MVVM architecture (why you used it)
- Provider state management
- Firebase setup and usage
- REST API integration

✅ **Prepare Questions to Ask**
- "What does the tech stack look like?"
- "What kind of apps will I be working on?"
- "What's the team structure?"
- "What's the learning and growth path?"

## During Interview

✅ **Be Confident**
- You've built a complete app!
- You understand MVVM, Provider, Firebase
- You can explain your code

✅ **Think Out Loud**
- Explain your thought process
- Don't rush to answer
- Ask clarifying questions

✅ **Show Enthusiasm**
- Express excitement about Flutter
- Mention what you enjoyed learning
- Show willingness to learn more

✅ **Be Honest**
- If you don't know something, say so
- Show how you'd find the answer
- Mention related knowledge

## Common Mistakes to Avoid

❌ **Don't Say "I Don't Know" and Stop**
- ✅ Instead: "I haven't used that specifically, but I understand the concept because..."

❌ **Don't Memorize Code**
- ✅ Instead: Understand concepts and explain in your words

❌ **Don't Rush**
- ✅ Instead: Take time to think and give thoughtful answers

❌ **Don't Badmouth Previous Employers/Projects**
- ✅ Instead: Focus on what you learned

---

# Quick Reference Cheat Sheet

## Must-Know Flutter Widgets
```
Layout: Container, Row, Column, Stack, Expanded
Input: TextField, Button, Checkbox, Switch
Display: Text, Image, Icon, Card
Scrolling: ListView, GridView, SingleChildScrollView
Structure: Scaffold, AppBar, Drawer
Interactive: InkWell, GestureDetector, Dismissible
```

## Must-Know OOP Concepts
```
Encapsulation: Hide data with private variables (_)
Inheritance: Child extends parent (extends)
Polymorphism: Override methods (@override)
Abstraction: Hide complexity (abstract class)
```

## Must-Know Architecture
```
MVVM = Model + View + ViewModel
Model: Data classes
View: UI screens
ViewModel: Business logic + State
```

## Must-Know State Management
```
Provider: Recommended solution
ChangeNotifier: Base class for ViewModels
Consumer: Listen to changes
notifyListeners(): Update UI
```

## Must-Know Firebase
```
Auth: Sign up, sign in, sign out
Firestore: Add, get, update, delete
Real-time: Streams for live updates
Security: Rules to protect data
```

## Must-Know Git Commands
```
git add .
git commit -m "message"
git push
git pull
git branch
git checkout -b new-branch
```

---

# Final Words

You have built a **complete, production-ready Flutter app** with:
- ✅ Clean MVVM architecture
- ✅ Firebase authentication and database
- ✅ Provider state management
- ✅ REST API integration
- ✅ Multi-currency support
- ✅ Full CRUD operations
- ✅ Real-time data sync

You are **ready for this interview**! Be confident, explain your project clearly, and show your passion for Flutter development.

**Remember:**
- You know more than you think
- Your project demonstrates real-world skills
- It's okay not to know everything
- Show willingness to learn

**Good luck! You've got this! 🚀**

---

**Last Updated**: 2025-10-31
**Prepared For**: SBFC Finance - Flutter Developer Interview
