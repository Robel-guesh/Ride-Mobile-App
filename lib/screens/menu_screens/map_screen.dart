import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Alias the imports to avoid name conflict:
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:latlong2/latlong.dart' as ll;

import '../../services/location_service.dart';
import '../../controllers/ride_controller.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  gmaps.GoogleMapController? mapController;
  final RideController rideController = Get.find<RideController>();

  // Helper: convert latlong2.LatLng -> google_maps_flutter.LatLng
  gmaps.LatLng? _toGoogle(ll.LatLng? p) {
    if (p == null) return null;
    return gmaps.LatLng(p.latitude, p.longitude);
  }

  // Helper: convert list of latlong2 points -> list of google points
  List<gmaps.LatLng> _routeToGoogle(List<ll.LatLng> pts) =>
      pts.map((p) => gmaps.LatLng(p.latitude, p.longitude)).toList();

  Future<void> getCurrentLocation() async {
    final position = await LocationService().getCurrentLocation();
    if (position != null) {
      final googlePos = gmaps.LatLng(position.latitude, position.longitude);

      // Update RideController (latlong2.LatLng)
      rideController.setCurrentLocation(
        ll.LatLng(position.latitude, position.longitude),
      );

      // Animate camera to current location
      mapController?.animateCamera(
        gmaps.CameraUpdate.newLatLngZoom(googlePos, 15),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final ll.LatLng? currentLl = rideController.currentLatLng.value;
        final ll.LatLng? destLl = rideController.destinationLatLng.value;
        final List<ll.LatLng> routeLl = rideController.routePoints;

        final gmaps.LatLng? current = _toGoogle(currentLl);
        final gmaps.LatLng? destination = _toGoogle(destLl);
        final List<gmaps.LatLng> route = _routeToGoogle(routeLl);

        final initialTarget = current ?? const gmaps.LatLng(0, 0);
        final initialZoom = current != null ? 15.0 : 2.0;

        return gmaps.GoogleMap(
          onMapCreated: (controller) {
            mapController = controller;
            // 👇 automatically zoom when map is ready
            getCurrentLocation();
          },
          initialCameraPosition: gmaps.CameraPosition(
            target: initialTarget,
            zoom: initialZoom,
          ),
          markers: {
            if (current != null)
              gmaps.Marker(
                markerId: const gmaps.MarkerId('current'),
                position: current,
                icon: gmaps.BitmapDescriptor.defaultMarkerWithHue(
                  gmaps.BitmapDescriptor.hueBlue,
                ),
              ),
            if (destination != null)
              gmaps.Marker(
                markerId: const gmaps.MarkerId('destination'),
                position: destination,
                icon: gmaps.BitmapDescriptor.defaultMarkerWithHue(
                  gmaps.BitmapDescriptor.hueRed,
                ),
              ),
          },
          polylines: {
            if (route.isNotEmpty)
              gmaps.Polyline(
                polylineId: const gmaps.PolylineId('route'),
                points: route,
                width: 4,
                color: Colors.green,
              ),
          },
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: getCurrentLocation,
        child: const Icon(Icons.my_location),
      ),
    );
  }
}
