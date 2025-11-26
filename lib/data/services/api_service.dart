import 'package:dio/dio.dart';
import '../../core/constants.dart';

class ApiService {
  final Dio _dio;

  ApiService()
      : _dio = Dio(
          BaseOptions(
            baseUrl: AppConstants.baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

  Future<Response> login(String email, String password) async {
    try {
      final response = await _dio.post(
        AppConstants.loginEndpoint,
        data: {
          'email': email,
          'password': password,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> fetchUsers({int page = 1}) async {
    try {
      final response = await _dio.get(
        AppConstants.usersEndpoint,
        queryParameters: {'page': page},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
