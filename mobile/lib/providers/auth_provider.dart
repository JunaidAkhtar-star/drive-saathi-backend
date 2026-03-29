import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../services/api_service.dart';
import '../utils/hive_service.dart';

class AuthProvider extends ChangeNotifier {
  final _api = ApiService();

  bool _isLoading = false;
  String? _error;
  String? _devOtp;
  String? _token;
  String? _phone;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get devOtp => _devOtp;
  bool get isAuthenticated => _token != null;

  Future<bool> checkExistingSession() async {
    _token = await HiveService.getToken();
    notifyListeners();
    return _token != null;
  }

  Future<bool> login(String phone) async {
    _setLoading(true);
    _error = null;
    _devOtp = null;
    _phone = phone;

    try {
      final res = await _api.post('/auth/login', data: {'phone': phone});
      _devOtp = res.data['devOtp'] as String?;
      _setLoading(false);
      notifyListeners();
      return true;
    } on DioError catch (e) {
      _error = e.response?.data['error']?.toString() ?? 'Failed to send OTP';
      _setLoading(false);
      notifyListeners();
      return false;
    } catch (_) {
      _error = 'Failed to send OTP';
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  Future<bool> verifyOtp(String otp) async {
    if (_phone == null) {
      _error = 'Phone number missing';
      notifyListeners();
      return false;
    }

    _setLoading(true);
    _error = null;

    try {
      final res = await _api.post(
        '/auth/verify',
        data: {'phone': _phone, 'otp': otp},
      );

      _token = res.data['token'] as String;
      await HiveService.saveToken(_token!);

      _setLoading(false);
      notifyListeners();
      return true;
    } on DioError catch (e) {
      _error = e.response?.data['error']?.toString() ?? 'Invalid OTP';
      _setLoading(false);
      notifyListeners();
      return false;
    } catch (_) {
      _error = 'Failed to verify OTP';
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _token = null;
    _phone = null;
    _devOtp = null;
    await HiveService.clearToken();
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
