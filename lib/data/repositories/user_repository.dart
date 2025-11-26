import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class UserRepository {
  final ApiService _apiService;

  UserRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  Future<List<UserModel>> getUsers({int page = 1}) async {
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return _getCachedUsers();
    }

    try {
      final response = await _apiService.fetchUsers(page: page);
      final List<dynamic> data = response.data['data'];
      final users = data.map((json) => UserModel.fromJson(json)).toList();
      
      // Cache the first page of users
      if (page == 1) {
        await _cacheUsers(users);
      }
      
      return users;
    } catch (e) {
      // Fallback to cache on error
      try {
        return await _getCachedUsers();
      } catch (_) {
        rethrow; // If cache fails too, throw original error
      }
    }
  }

  Future<void> _cacheUsers(List<UserModel> users) async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(users.map((u) => u.toJson()).toList());
    await prefs.setString(AppConstants.userCacheKey, jsonString);
  }

  Future<List<UserModel>> _getCachedUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(AppConstants.userCacheKey);
    
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('No internet connection and no cached data available.');
    }
  }
}
