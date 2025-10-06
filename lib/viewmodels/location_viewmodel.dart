import 'package:flutter/material.dart';
import 'dart:async';
import '../models/location_model.dart';
import '../services/location_service.dart';
import '../services/geocoding_service.dart';

class LocationViewModel extends ChangeNotifier {
  LocationModel? _currentLocation;
  List<LocationModel> _searchResults = [];
  bool _isLoading = false;
  bool _isSearching = false;
  bool _isTrackingLocation = false;
  String? _errorMessage;

  final LocationService _locationService = LocationService();
  final GeocodingService _geocodingService = GeocodingService();
  StreamSubscription<LocationModel>? _locationSubscription;

  LocationModel? get currentLocation => _currentLocation;
  List<LocationModel> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  bool get isTrackingLocation => _isTrackingLocation;
  String? get errorMessage => _errorMessage;

  Future<void> getCurrentLocation() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentLocation = await _locationService.getCurrentLocation();

      final address = await _geocodingService.getAddressFromCoordinates(
        _currentLocation!.latitude,
        _currentLocation!.longitude,
      );

      if (address != null) {
        _currentLocation = LocationModel(
          latitude: _currentLocation!.latitude,
          longitude: _currentLocation!.longitude,
          address: address,
          timestamp: _currentLocation!.timestamp,
        );
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void startLocationTracking() {
    if (_isTrackingLocation) return;

    _isTrackingLocation = true;
    _errorMessage = null;
    notifyListeners();

    _locationSubscription = _locationService.getLocationStream().listen(
      (location) {
        _currentLocation = location;
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        _isTrackingLocation = false;
        notifyListeners();
      },
    );
  }

  void stopLocationTracking() {
    _locationSubscription?.cancel();
    _locationSubscription = null;
    _isTrackingLocation = false;
    notifyListeners();
  }

  Future<void> searchAddresses(String query) async {
    if (query.trim().isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _searchResults = await _geocodingService.searchAddresses(query);
    } catch (e) {
      _errorMessage = 'Erro ao buscar endereços: $e';
      _searchResults = [];
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  void selectSearchResult(LocationModel location) {
    _currentLocation = location;
    _searchResults = [];
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void updateLocation(LocationModel location) {
    _currentLocation = location;
    notifyListeners();
  }

  void clearSearchResults() {
    _searchResults = [];
    notifyListeners();
  }

  @override
  void dispose() {
    stopLocationTracking();
    super.dispose();
  }
}
