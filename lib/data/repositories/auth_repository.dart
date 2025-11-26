import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants.dart';
import '../services/api_service.dart';

class AuthRepository {
  final ApiService _apiService;

  AuthRepository({ApiService? apiService}) 
      : _apiService = apiService ?? ApiService();

  Future<String> login(String email, String password) async {
    try {
      final response = await _apiService.login(email, password);
      final token = response.data['token'];
      
      // Cache token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.tokenKey, token);
      
      return token;
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(AppConstants.tokenKey);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
  }
}
