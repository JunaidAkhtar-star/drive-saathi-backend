import 'api_service.dart';
import '../models/user.dart';

class AuthService {
  final ApiService _api = ApiService();

  Future<Map<String, dynamic>> login(String phone) async {
    final response = await _api.post('/auth/login', data: {'phone': phone});
    return response.data;
  }

  Future<Map<String, dynamic>> verifyOtp(String phone, String otp) async {
    final response = await _api.post(
      '/auth/verify',
      data: {'phone': phone, 'otp': otp},
    );
    return response.data;
  }

  Future<User> getProfile() async {
    final response = await _api.get('/auth/profile');
    return User.fromJson(response.data);
  }

  Future<User> updateProfile(Map<String, dynamic> data) async {
    final response = await _api.put('/auth/profile', data: data);
    return User.fromJson(response.data);
  }
}
