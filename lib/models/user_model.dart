// INTERVIEW NOTE: This demonstrates OOP ENCAPSULATION principle
// Private variables with getters showcase data hiding and controlled access

/// User model representing authenticated user data
/// Uses encapsulation with private fields and public getters
class UserModel {
  final String _uid;
  final String _email;
  final String? _displayName;

  // Constructor with required and optional named parameters
  UserModel({
    required String uid,
    required String email,
    String? displayName,
  })  : _uid = uid,
        _email = email,
        _displayName = displayName;

  // INTERVIEW NOTE: Getters provide controlled read-only access to private fields
  String get uid => _uid;
  String get email => _email;
  String? get displayName => _displayName;

  // INTERVIEW NOTE: Factory constructor for creating object from JSON (API/Firestore)
  // Demonstrates ABSTRACTION - hiding complex parsing logic
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
    );
  }

  // INTERVIEW NOTE: Convert object to JSON for storing in Firestore
  // Essential for serialization in Flutter apps
  Map<String, dynamic> toJson() {
    return {
      'uid': _uid,
      'email': _email,
      'displayName': _displayName,
    };
  }

  // INTERVIEW NOTE: Override toString for debugging purposes
  @override
  String toString() {
    return 'UserModel(uid: $_uid, email: $_email, displayName: $_displayName)';
  }

  // INTERVIEW NOTE: Implementing equality operators for object comparison
  // Important for state management and testing
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserModel && other._uid == _uid && other._email == _email;
  }

  @override
  int get hashCode => _uid.hashCode ^ _email.hashCode;
}
