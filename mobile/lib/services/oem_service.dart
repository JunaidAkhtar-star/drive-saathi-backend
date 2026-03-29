import 'api_service.dart';
import '../models/garage.dart';

class OemService {
  final ApiService _api = ApiService();

  Future<List<Garage>> getNearbyGarages(
    String brand,
    double lat,
    double lng, {
    double radius = 10,
  }) async {
    final response = await _api.get(
      '/oem/garages/nearby',
      queryParameters: {
        'brand': brand,
        'lat': lat,
        'lng': lng,
        'radius': radius,
      },
    );
    return (response.data as List).map((g) => Garage.fromJson(g)).toList();
  }

  Future<List<Garage>> getAllGarages({String? brand}) async {
    final queryParams = brand != null ? {'brand': brand} : null;
    final response = await _api.get(
      '/oem/garages',
      queryParameters: queryParams,
    );
    return (response.data as List).map((g) => Garage.fromJson(g)).toList();
  }
}
