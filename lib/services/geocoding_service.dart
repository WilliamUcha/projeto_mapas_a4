import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'dart:convert';
import '../models/location_model.dart';

class GeocodingService {
  static const String _nominatimBaseUrl = 'https://nominatim.openstreetmap.org';

  Future<List<LocationModel>> searchAddresses(String query) async {
    if (query.trim().isEmpty) return [];

    try {
      final encodedQuery = Uri.encodeComponent(query);
      final url =
          '$_nominatimBaseUrl/search?q=$encodedQuery&format=json&limit=5&countrycodes=br';

      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': 'flutter_mapas_osm/1.0'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map<LocationModel>((item) {
          return LocationModel(
            latitude: double.parse(item['lat']),
            longitude: double.parse(item['lon']),
            address: item['display_name'],
            timestamp: DateTime.now(),
          );
        }).toList();
      }
    } catch (e) {
      throw Exception('Erro ao buscar endereços: $e');
    }

    return [];
  }

  Future<String?> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return '${place.street}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}';
      }
    } catch (e) {
      debugPrint('Erro ao obter endereço: $e');
    }
    return null;
  }

  Future<LocationModel?> getLocationFromAddress(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        Location location = locations.first;
        return LocationModel(
          latitude: location.latitude,
          longitude: location.longitude,
          address: address,
          timestamp: DateTime.now(),
        );
      }
    } catch (e) {
      debugPrint('Erro ao obter coordenadas: $e');
    }
    return null;
  }
}
