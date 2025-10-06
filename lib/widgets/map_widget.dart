import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../viewmodels/location_viewmodel.dart';
import '../models/location_model.dart';

class MapWidget extends StatefulWidget {
  const MapWidget({Key? key}) : super(key: key);

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  final MapController _mapController = MapController();
  LatLng? _lastCenter;

  @override
  Widget build(BuildContext context) {
    return Consumer<LocationViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.currentLocation != null) {
          final newCenter = LatLng(
            viewModel.currentLocation!.latitude,
            viewModel.currentLocation!.longitude,
          );

          if (_lastCenter == null ||
              _calculateDistance(_lastCenter!, newCenter) > 50) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _mapController.move(newCenter, 15.0);
            });
            _lastCenter = newCenter;
          }
        }

        return FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: viewModel.currentLocation != null
                ? LatLng(
                    viewModel.currentLocation!.latitude,
                    viewModel.currentLocation!.longitude,
                  )
                : LatLng(-29.6867, -53.8076),
            initialZoom: 15.0,
            maxZoom: 18.0,
            minZoom: 5.0,
            onTap: _onMapTap,
          ),
          children: [
            // Camada de tiles do OpenStreetMap
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'br.edu.ifsul.flutter_mapas_osm',
              maxZoom: 18,
            ),

            // Marcadores
            MarkerLayer(markers: _buildMarkers(viewModel)),

            // Botões de zoom
            RichAttributionWidget(
              attributions: [
                TextSourceAttribution(
                  'OpenStreetMap contributors',
                  onTap: () {},
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  List<Marker> _buildMarkers(LocationViewModel viewModel) {
    List<Marker> markers = [];

    // Marcador da localização atual
    if (viewModel.currentLocation != null) {
      markers.add(
        Marker(
          point: LatLng(
            viewModel.currentLocation!.latitude,
            viewModel.currentLocation!.longitude,
          ),
          child: GestureDetector(
            onTap: () => _showLocationInfo(context, viewModel.currentLocation!),
            child: Container(
              decoration: BoxDecoration(
                color: viewModel.isTrackingLocation
                    ? Colors.green
                    : Colors.blue,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.person_pin_circle,
                color: Colors.white,
                size: 35,
              ),
            ),
          ),
        ),
      );
    }

    return markers;
  }

  void _onMapTap(TapPosition tapPosition, LatLng point) {
    // Criar uma nova localização no ponto clicado
    final newLocation = LocationModel(
      latitude: point.latitude,
      longitude: point.longitude,
      timestamp: DateTime.now(),
    );

    // Mostrar informações do ponto clicado
    _showLocationInfo(context, newLocation);
  }

  void _showLocationInfo(BuildContext context, LocationModel location) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Informações da Localização',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  const Icon(Icons.place, color: Colors.red),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Latitude: ${location.latitude.toStringAsFixed(6)}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Row(
                children: [
                  const Icon(Icons.place, color: Colors.red),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Longitude: ${location.longitude.toStringAsFixed(6)}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              if (location.address != null) ...[
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.blue),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Endereço: ${location.address}',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],

              Row(
                children: [
                  const Icon(Icons.access_time, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Horário: ${location.timestamp.toString().split('.')[0]}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Fechar'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  double _calculateDistance(LatLng point1, LatLng point2) {
    const Distance distance = Distance();
    return distance.as(LengthUnit.Meter, point1, point2);
  }
}
