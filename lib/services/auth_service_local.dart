import 'package:flutter/foundation.dart';

class User {
  final String uid;
  final String email;
  final String name;
  String? bloodType;
  String? allergies;
  String? medicalConditions;
  String? medications;
  String? emergencyContact;
  String? emergencyContactPhone;
  String? age;
  String? height;
  String? weight;

  User({
    required this.uid,
    required this.email,
    required this.name,
    this.bloodType,
    this.allergies,
    this.medicalConditions,
    this.medications,
    this.emergencyContact,
    this.emergencyContactPhone,
    this.age,
    this.height,
    this.weight,
  });

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'bloodType': bloodType,
      'allergies': allergies,
      'medicalConditions': medicalConditions,
      'medications': medications,
      'emergencyContact': emergencyContact,
      'emergencyContactPhone': emergencyContactPhone,
      'age': age,
      'height': height,
      'weight': weight,
      'createdAt': DateTime.now(),
      'updatedAt': DateTime.now(),
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      bloodType: json['bloodType'],
      allergies: json['allergies'],
      medicalConditions: json['medicalConditions'],
      medications: json['medications'],
      emergencyContact: json['emergencyContact'],
      emergencyContactPhone: json['emergencyContactPhone'],
      age: json['age'],
      height: json['height'],
      weight: json['weight'],
    );
  }
}

class AuthService extends ChangeNotifier {
  // Mock local storage for users
  static final Map<String, Map<String, dynamic>> _mockUsers = {};
  
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isLoading => _isLoading;

  // Initialize the service
  Future<void> initialize() async {
    try {
      // For now, no persistent storage - users start logged out
      // Once Firebase is configured, this will load from there
      debugPrint('AuthService initialized (using local mock)');
    } catch (e) {
      debugPrint('Error initializing auth: $e');
    }
  }

  // Sign up
  Future<bool> signup({
    required String email,
    required String name,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      if (email.isEmpty || name.isEmpty || password.isEmpty) {
        throw Exception('All fields are required');
      }

      if (password != confirmPassword) {
        throw Exception('Passwords do not match');
      }

      if (password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }

      _isLoading = true;
      notifyListeners();

      // Check if user already exists
      if (_mockUsers.containsKey(email)) {
        throw Exception('Email already registered');
      }

      // Create new user (using email as uid for mock)
      final uid = DateTime.now().millisecondsSinceEpoch.toString();
      final user = User(
        uid: uid,
        email: email,
        name: name,
      );

      // Store in mock users
      _mockUsers[email] = {
        'uid': uid,
        'email': email,
        'name': name,
        'password': password, // In real app, never store plain passwords!
      };

      _currentUser = user;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      throw Exception(e.toString());
    }
  }

  // Login
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        throw Exception('Email and password required');
      }

      _isLoading = true;
      notifyListeners();

      // Check if user exists
      if (!_mockUsers.containsKey(email)) {
        throw Exception('User not found');
      }

      // Verify password
      if (_mockUsers[email]!['password'] != password) {
        throw Exception('Wrong password');
      }

      // Load user
      final userData = _mockUsers[email]!;
      _currentUser = User(
        uid: userData['uid'],
        email: userData['email'],
        name: userData['name'],
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      throw Exception(e.toString());
    }
  }

  // Update user profile
  Future<void> updateUserProfile({
    String? bloodType,
    String? allergies,
    String? medicalConditions,
    String? medications,
    String? emergencyContact,
    String? emergencyContactPhone,
    String? age,
    String? height,
    String? weight,
  }) async {
    if (_currentUser == null) {
      throw Exception('No user logged in');
    }

    try {
      _isLoading = true;
      notifyListeners();

      // Update local user object
      _currentUser!.bloodType = bloodType;
      _currentUser!.allergies = allergies;
      _currentUser!.medicalConditions = medicalConditions;
      _currentUser!.medications = medications;
      _currentUser!.emergencyContact = emergencyContact;
      _currentUser!.emergencyContactPhone = emergencyContactPhone;
      _currentUser!.age = age;
      _currentUser!.height = height;
      _currentUser!.weight = weight;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      throw Exception('Failed to update profile: $e');
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      _isLoading = true;
      notifyListeners();

      _currentUser = null;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      throw Exception('Logout failed: $e');
    }
  }
}
