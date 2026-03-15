import 'package:flutter/foundation.dart';
import 'api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  final String uid;
  final String email;
  final String name;
  final String address;
  final String contactNumber;

  User({
    required this.uid,
    required this.email,
    required this.name,
    this.address = '',
    this.contactNumber = '',
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      contactNumber: json['contact_number'] ?? '',
    );
  }
}

class AuthServiceNode extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final hospitalId = prefs.getString('hospital_id');
    final token = prefs.getString('auth_token');
    final name = prefs.getString('hospital_name') ?? 'Hospital Partner';
    final address = prefs.getString('hospital_address') ?? '';
    final contact = prefs.getString('hospital_contact') ?? '';
    
    if (hospitalId != null && token != null) {
      // Session exists
      _currentUser = User(
        uid: hospitalId, 
        email: hospitalId, 
        name: name,
        address: address,
        contactNumber: contact,
      );
      notifyListeners();
    }
  }

  Future<bool> login({required String email, required String password}) async {
    _isLoading = true;
    notifyListeners();
    try {
      final hospitalId = await ApiService.loginHospital(email, password);
      if (hospitalId != null) {
        final prefs = await SharedPreferences.getInstance();
        // For simplicity, we use hospitalId (email) as name initially if not returned by API
        // In a real app, the login API would return the full profile
        final name = prefs.getString('hospital_name') ?? 'Hospital Partner';
        final address = prefs.getString('hospital_address') ?? '';
        final contact = prefs.getString('hospital_contact') ?? '';

        _currentUser = User(
          uid: hospitalId, 
          email: email, 
          name: name,
          address: address,
          contactNumber: contact,
        );
        _isLoading = false;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<bool> signup({
    required String email,
    required String name,
    required String password,
    required String confirmPassword,
    double lat = 0.0,
    double lng = 0.0,
    String address = '',
    String contactNumber = '',
  }) async {
    if (password != confirmPassword) {
      throw Exception('Passwords do not match');
    }

    _isLoading = true;
    notifyListeners();
    try {
      final hospitalId = await ApiService.registerHospital(
        name: name,
        address: address,
        contactNumber: contactNumber,
        email: email,
        password: password,
        lat: lat,
        lng: lng,
      );
      if (hospitalId != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('hospital_name', name);
        await prefs.setString('hospital_address', address);
        await prefs.setString('hospital_contact', contactNumber);

        _currentUser = User(
          uid: hospitalId, 
          email: email, 
          name: name,
          address: address,
          contactNumber: contactNumber,
        );
        _isLoading = false;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('hospital_id');
    await prefs.remove('auth_token');
    await prefs.remove('hospital_name');
    await prefs.remove('hospital_address');
    await prefs.remove('hospital_contact');
    _currentUser = null;
    notifyListeners();
  }
}
