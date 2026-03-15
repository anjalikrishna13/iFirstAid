import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';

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
  final firebase_auth.FirebaseAuth _firebaseAuth = firebase_auth.FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isLoading => _isLoading;

  // Initialize the service
  Future<void> initialize() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser != null) {
        await _loadUserProfile(firebaseUser.uid);
      }
    } catch (e) {
      debugPrint('Error initializing auth: $e');
    }
  }

  // Load user profile from Firestore
  Future<void> _loadUserProfile(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        _currentUser = User.fromJson(doc.data() ?? {});
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading user profile: $e');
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

      // Create Firebase user
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      
      // Create user document in Firestore
      final user = User(
        uid: uid,
        email: email,
        name: name,
      );

      await _firestore.collection('users').doc(uid).set(user.toJson());

      _currentUser = user;
      _isLoading = false;
      notifyListeners();
      return true;
    } on firebase_auth.FirebaseAuthException catch (e) {
      _isLoading = false;
      notifyListeners();
      if (e.code == 'email-already-in-use') {
        throw Exception('Email already registered');
      }
      throw Exception(e.message ?? 'Signup failed');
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

      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      await _loadUserProfile(uid);

      _isLoading = false;
      notifyListeners();
      return true;
    } on firebase_auth.FirebaseAuthException catch (e) {
      _isLoading = false;
      notifyListeners();
      if (e.code == 'user-not-found') {
        throw Exception('User not found');
      } else if (e.code == 'wrong-password') {
        throw Exception('Wrong password');
      }
      throw Exception(e.message ?? 'Login failed');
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

      // Update in Firestore
      await _firestore.collection('users').doc(_currentUser!.uid).update({
        'bloodType': bloodType,
        'allergies': allergies,
        'medicalConditions': medicalConditions,
        'medications': medications,
        'emergencyContact': emergencyContact,
        'emergencyContactPhone': emergencyContactPhone,
        'age': age,
        'height': height,
        'weight': weight,
        'updatedAt': DateTime.now(),
      });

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

      await _firebaseAuth.signOut();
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
