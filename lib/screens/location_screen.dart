import 'package:flutter/material.dart';
import '../services/location_service.dart';
import '../services/local_storage_service.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  String myLocation = '';
  final LocationService locationService = LocationService();
  final LocalStorageService _localStorageService = LocalStorageService();
  Future<void> _getLocation() async {
    final location = await locationService.getCurrentLocation();
    setState(() {
      myLocation = location.toString();
    });
  }

  void updateLocation(BuildContext context) {
    print(myLocation);
    Navigator.pushReplacementNamed(
      context,
      '/login',
      // arguments: {'location': myLocation},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            color: Colors.white,
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.my_location, size: 40, color: Colors.blue),
                  const SizedBox(height: 20),

                  Text(
                    'Enable Your Location',
                    style: TextStyle(fontSize: 20, color: Colors.blue[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'Choose your location to start finding requests around you',
                        style: const TextStyle(fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        await _getLocation(); // Get the location
                        updateLocation(
                          context,
                        ); // Navigate after getting location
                      },

                      // _getLocation,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[600],
                        foregroundColor: Colors.white,
                        minimumSize: const Size(150, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),

                      child: const Text('Use my location'),
                    ),
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed:
                          // () => updateLocation(context),
                          () {
                            Navigator.pushReplacementNamed(context, '/login');
                          },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.blue[600]!, width: 1),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Skip for now',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  if (myLocation.isNotEmpty)
                    Text(
                      myLocation,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
