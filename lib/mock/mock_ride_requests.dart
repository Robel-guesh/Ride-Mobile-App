// import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/ride_request.dart';
import 'package:latlong2/latlong.dart';

final List<RideRequest> mockRideRequests = [
  RideRequest(
    id: "1",
    origin: LatLng(13.5314766, 39.5116712),
    destination: LatLng(13.4955118, 39.4886312),
    src: "Mekelle University",
    dest: "Hawelti",
    price: 150.0,
    timestamp: DateTime.now().subtract(const Duration(days: 1)),
  ),
  RideRequest(
    id: "2",
    origin: LatLng(13.4977, 39.4789),
    destination: LatLng(13.5230, 39.5005),
    src: "Kedamay weyane",
    dest: "Serawat",
    price: 120.0,
    timestamp: DateTime.now().subtract(const Duration(hours: 1)),
  ),
  RideRequest(
    id: "3",
    origin: LatLng(13.4691, 39.5336),
    destination: LatLng(13.4955118, 39.4886312),
    src: "Sheba College",
    dest: "Adi shimdihun",
    price: 300.0,
    timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
  ),
];
