import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../models/booking.dart';
import '../services/api_service.dart';
import '../widgets/status_chip.dart';

class TrackingScreen extends StatefulWidget {
  static const String routeName = '/tracking';

  final int bookingId;

  const TrackingScreen({super.key, required this.bookingId});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  Booking? _booking;
  bool _isLoading = true;
  String? _error;
  int? _etaMinutes;

  @override
  void initState() {
    super.initState();
    _loadBooking();
  }

  Future<void> _loadBooking() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final api = ApiService();
      final Response res =
          await api.get('/tracking/booking/${widget.bookingId}');

      final data = res.data as Map<String, dynamic>;
      _etaMinutes = data['eta_minutes'] as int?;
      _booking = Booking.fromJson(data);

      setState(() {
        _isLoading = false;
      });
    } on DioError catch (e) {
      setState(() {
        _error =
            e.response?.data?['error']?.toString() ?? 'Failed to load tracking';
        _isLoading = false;
      });
    } catch (_) {
      setState(() {
        _error = 'Failed to load tracking';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Tracking')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : _booking == null
                  ? const Center(child: Text('Booking not found'))
                  : Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Booking #${_booking!.id}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              StatusChip(status: _booking!.statusText),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Vehicle: ${_booking!.vehicle}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Garage: ${_booking!.garage}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Service: ${_booking!.serviceType}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Price: ${_booking!.priceText}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'ETA: ${_etaMinutes ?? _booking!.etaMinutes} min',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
    );
  }
}
