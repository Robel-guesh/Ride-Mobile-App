import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationPoint {
  final String name;
  final LatLng coordinates;

  LocationPoint({required this.name, required this.coordinates});
}

final List<LocationPoint> mockLocations = [
  LocationPoint(
    name: "Mekelle University - Main Campus",
    coordinates: const LatLng(13.5314766, 39.5116712),
  ),
  LocationPoint(
    name: "Mekelle Piazza",
    coordinates: const LatLng(13.4955118, 39.4886312),
  ),
  LocationPoint(
    name: "Ayder Referral Hospital",
    coordinates: const LatLng(13.4977, 39.4789),
  ),
  LocationPoint(
    name: "Romanat Park",
    coordinates: const LatLng(13.5230, 39.5005),
  ),
  LocationPoint(
    name: "Mekelle Airport (Alula Aba Nega)",
    coordinates: const LatLng(13.4691, 39.5336),
  ),
];
