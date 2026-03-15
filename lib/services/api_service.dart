import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Determine base URL based on platform
  static String get baseUrl {
    // TIP: Change this to yours computer's local IP (e.g. '192.168.1.5') 
    // if testing on a physical mobile device.
    
    // Default for Web / Desktop / Simulator
    const String url = 'http://localhost:5000/api'; 
    
    // For Android Emulator, use:
    // const String url = 'http://10.0.2.2:5000/api';
    
    print('ApiService: Connecting to $url');
    return url;
  }
  
  static Future<String?> loginHospital(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final hospitalId = data['hospital_id'];
        final token = data['token'];
        
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('hospital_id', hospitalId);
        await prefs.setString('auth_token', token);
        
        return hospitalId;
      } else {
        throw Exception(jsonDecode(response.body)['detail'] ?? 'Login failed');
      }
    } catch (e) {
      print('ApiService Error: $e');
      throw Exception('Could not connect to server. Ensure it is running at $baseUrl');
    }
  }

  static Future<String?> registerHospital({
    required String name,
    required String address,
    required String contactNumber,
    required String email,
    required String password,
    required double lat,
    required double lng,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'address': address,
        'contact_number': contactNumber,
        'email': email,
        'password': password,
        'lat': lat,
        'lng': lng,
      }),
    );

    if (response.statusCode == 200) {
       final data = jsonDecode(response.body);
       final hospitalId = data['hospital_id'];
       final token = data['token'];
       
       final prefs = await SharedPreferences.getInstance();
       await prefs.setString('hospital_id', hospitalId);
       await prefs.setString('auth_token', token);
       
       return hospitalId;
    } else {
      throw Exception(jsonDecode(response.body)['detail'] ?? 'Registration failed');
    }
  }

  static Future<List<dynamic>> getInventory(String hospitalId) async {
    final response = await http.get(Uri.parse('$baseUrl/inventory/$hospitalId'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load inventory');
    }
  }

  static Future<void> updateInventory({
    required String hospitalId,
    required String itemName,
    required bool inStock,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    final response = await http.post(
      Uri.parse('$baseUrl/inventory/$hospitalId'),
      headers: {
        'Content-Type': 'application/json',
        'x-auth-token': token ?? '',
      },
      body: jsonEncode({
        'item_name': itemName,
        'in_stock': inStock,
      }),
    );
    if (response.statusCode != 200) {
       final error = jsonDecode(response.body)['detail'] ?? 'Failed to update inventory';
       throw Exception(error);
    }
  }

  static Future<void> deleteInventoryItem(String hospitalId, String itemName) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    final response = await http.delete(
      Uri.parse('$baseUrl/inventory/$hospitalId/$itemName'),
      headers: {
        'x-auth-token': token ?? '',
      },
    );
    if (response.statusCode != 200) {
      final error = jsonDecode(response.body)['detail'] ?? 'Failed to delete item';
      throw Exception(error);
    }
  }

  static Future<List<dynamic>> searchTreatments(String query, double lat, double lng) async {
    final response = await http.get(
      Uri.parse('${baseUrl}/search?query=$query&user_lat=$lat&user_lng=$lng'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to search treatments');
    }
  }
}
