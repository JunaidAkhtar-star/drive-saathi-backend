import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../models/vehicle.dart';
import '../services/api_service.dart';

class VehicleProvider extends ChangeNotifier {
  final List<Vehicle> _items = [];
  bool isLoading = false;
  String? error;

  List<Vehicle> get items => List.unmodifiable(_items);

  Future<void> fetchVehicles() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final api = ApiService();
      final Response res = await api.get('/vehicle');

      _items
        ..clear()
        ..addAll(
          (res.data as List)
              .map((v) => Vehicle.fromJson(v as Map<String, dynamic>)),
        );

      isLoading = false;
      notifyListeners();
    } on DioError catch (e) {
      error =
          e.response?.data?['error']?.toString() ?? 'Failed to load vehicles';
      isLoading = false;
      notifyListeners();
    } catch (_) {
      error = 'Failed to load vehicles';
      isLoading = false;
      notifyListeners();
    }
  }
}
