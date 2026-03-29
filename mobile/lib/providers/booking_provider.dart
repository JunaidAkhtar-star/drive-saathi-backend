import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../models/booking.dart';
import '../services/api_service.dart';

class BookingProvider extends ChangeNotifier {
  final List<Booking> _bookings = [];
  Booking? _activeBooking;
  bool isLoading = false;
  String? error;

  List<Booking> get bookings => List.unmodifiable(_bookings);
  Booking? get activeBooking => _activeBooking;

  Future<void> fetchBookings() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final api = ApiService();

      // All bookings
      final Response listRes = await api.get('/bookings');
      _bookings
        ..clear()
        ..addAll(
          (listRes.data as List)
              .map((b) => Booking.fromJson(b as Map<String, dynamic>)),
        );

      // Active booking (optional)
      try {
        final Response activeRes = await api.get('/bookings/active');
        _activeBooking =
            Booking.fromJson(activeRes.data as Map<String, dynamic>);
      } on DioError catch (e) {
        if (e.response?.statusCode == 404) {
          _activeBooking = null;
        } else {
          rethrow;
        }
      }

      isLoading = false;
      notifyListeners();
    } on DioError catch (e) {
      error =
          e.response?.data?['error']?.toString() ?? 'Failed to load bookings';
      isLoading = false;
      notifyListeners();
    } catch (_) {
      error = 'Failed to load bookings';
      isLoading = false;
      notifyListeners();
    }
  }
}
