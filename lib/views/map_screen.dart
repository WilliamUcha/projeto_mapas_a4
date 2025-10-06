import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/location_viewmodel.dart';
import '../widgets/map_widget.dart';
import '../widgets/search_bar_widget.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa OSM'),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Consumer<LocationViewModel>(
        builder: (context, viewModel, child) {
          return Column(
            children: [
              const SearchBarWidget(),

              Expanded(
                child: Stack(
                  children: [
                    const MapWidget(),

                    Positioned(
                      right: 16,
                      bottom: 20,
                      child: Column(
                        children: [
                          FloatingActionButton(
                            heroTag: "location",
                            onPressed: () {
                              viewModel.getCurrentLocation();
                            },
                            backgroundColor: Colors.blue,
                            child: viewModel.isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(
                                    Icons.my_location,
                                    color: Colors.white,
                                  ),
                          ),
                          const SizedBox(height: 12),

                          FloatingActionButton(
                            heroTag: "tracking",
                            onPressed: () {
                              if (viewModel.isTrackingLocation) {
                                viewModel.stopLocationTracking();
                              } else {
                                viewModel.startLocationTracking();
                              }
                            },
                            backgroundColor: viewModel.isTrackingLocation
                                ? Colors.red
                                : Colors.green,
                            child: Icon(
                              viewModel.isTrackingLocation
                                  ? Icons.location_off
                                  : Icons.location_on,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (viewModel.isTrackingLocation)
                      Positioned(
                        top: 16,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.location_on,
                                color: Colors.white,
                                size: 16,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Rastreando',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
