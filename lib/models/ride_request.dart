import 'package:latlong2/latlong.dart';

class RideRequest {
  final String id;
  final LatLng origin;
  final LatLng destination;
  final double price;
  final DateTime timestamp;
  final String? src;
  final String? dest;

  RideRequest({
    required this.id,
    required this.origin,
    required this.destination,
    required this.price,
    required this.timestamp,
    required this.src,
    required this.dest,
  });
}
