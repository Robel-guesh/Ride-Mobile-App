import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../models/ride_request.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import './driver_controller.dart';
import './token_controller.dart';

class RideController extends GetxController {
  var currentLatLng = Rxn<LatLng>();
  var destinationLatLng = Rxn<LatLng>();
  var routePoints = <LatLng>[].obs;
  var rideRequests = <RideRequest>[].obs;
  final driverController = Get.put(DriverController());
  final tokenController = Get.put(TokenController());

  /// Set current location
  void setCurrentLocation(LatLng pos) {
    currentLatLng.value = pos;
    destinationLatLng.value = null;
    routePoints.clear();
  }

  /// Set destination manually or via notification
  Future<void> setDestination(LatLng point) async {
    destinationLatLng.value = point;
    routePoints.clear();
    await _fetchRoute(currentLatLng.value!, point);
  }

  /// Add a new ride request (simulating a notification)
  void addRequest(RideRequest request) {
    rideRequests.add(request);
  }

  /// Accept ride → update destination + map
  Future<void> acceptRequest(RideRequest request) async {
    await setDestination(request.destination);
    rideRequests.remove(request);
  }

  /// Reject ride
  void rejectRequest(RideRequest request) {
    rideRequests.remove(request);
  }

  /// Delete request (without action)
  void deleteRequest(RideRequest request) {
    rideRequests.remove(request);
  }

  // Future<void> _fetchRoute(LatLng start, LatLng end) async {
  //   const apiKey = 'AIzaSyDwRjvxsjCyhUvAa6pMpA3CTkpjhhgjhj';
  //   final url = Uri.parse(
  //     'https://api.openrouteservice.org/v2/directions/foot-walking?api_key=$apiKey',
  //   );

  //   final body = json.encode({
  //     'coordinates': [
  //       [start.longitude, start.latitude],
  //       [end.longitude, end.latitude],
  //     ],
  //   });

  //   final response = await http.post(
  //     url,
  //     headers: {'Content-Type': 'application/json'},
  //     body: body,
  //   );

  //   if (response.statusCode == 200) {
  //     final data = json.decode(response.body);
  //     final geometry = data['features'][0]['geometry']['coordinates'] as List;
  //     final List<LatLng> route = geometry
  //         .map((coord) => LatLng(coord[1], coord[0]))
  //         .toList();

  //     routePoints.assignAll(route);
  //   } else {
  //     print('Failed to fetch route: ${response.body}');
  //   }
  // }
  Future<void> _fetchRoute(LatLng start, LatLng end) async {
    // Your Google Directions API key
    const apiKey = 'AIzaSyDwRjvxsjCyhUvAa6pMpA3CTkpFFuGf_fA';

    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/directions/json?'
      'origin=${start.latitude},${start.longitude}'
      '&destination=${end.latitude},${end.longitude}'
      '&mode=driving'
      '&key=$apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if ((data['routes'] as List).isNotEmpty) {
        final polylinePoints =
            data['routes'][0]['overview_polyline']['points'] as String;

        // Decode polyline into LatLng list
        routePoints.assignAll(_decodePolyline(polylinePoints));
      } else {
        print('No route found');
        routePoints.clear();
      }
    } else {
      print('Failed to fetch route: ${response.body}');
      routePoints.clear();
    }
  }

  /// Decode Google polyline into LatLng list
  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1e5, lng / 1e5));
    }
    return points;
  }
}
