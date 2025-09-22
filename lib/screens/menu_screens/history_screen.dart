// import 'package:flutter/material.dart';
// import 'package:latlong2/latlong.dart';

// class HistoryScreen extends StatelessWidget {
//   const HistoryScreen({super.key});

//   // Mock ride history as a list of maps
//   final List<Map<String, dynamic>> mockRideHistory = const [
//     {
//       "id": "1",
//       "origin": LatLng(13.5314766, 39.5116712), // Mekelle University
//       "destination": LatLng(13.4955118, 39.4886312), // Piazza
//       "price": 150.0,
//       "timestamp": "2025-09-18 10:20:00",
//     },
//     {
//       "id": "2",
//       "origin": LatLng(13.4977, 39.4789), // Ayder Hospital
//       "destination": LatLng(13.5230, 39.5005), // Romanat Park
//       "price": 120.0,
//       "timestamp": "2025-09-18 09:00:00",
//     },
//     {
//       "id": "3",
//       "origin": LatLng(13.4691, 39.5336), // Mekelle Airport
//       "destination": LatLng(13.4955118, 39.4886312), // Piazza
//       "price": 300.0,
//       "timestamp": "2025-09-17 14:30:00",
//     },
//   ];

//   // Format time ago
//   String _timeAgo(DateTime timestamp) {
//     final diff = DateTime.now().difference(timestamp);
//     if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
//     if (diff.inHours < 24) return "${diff.inHours} hrs ago";
//     return "${diff.inDays} days ago";
//   }

//   String _shortCoord(double v) => v.toStringAsFixed(3);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Ride History",
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),

//           Expanded(
//             child: ListView.builder(
//               itemCount: mockRideHistory.length,
//               itemBuilder: (context, index) {
//                 final ride = mockRideHistory[index];
//                 final timestamp = DateTime.parse(ride["timestamp"]);
//                 final origin = ride["origin"] as LatLng;
//                 final destination = ride["destination"] as LatLng;

//                 return Card(
//                   margin: const EdgeInsets.only(bottom: 14),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 3,
//                   child: ListTile(
//                     contentPadding: const EdgeInsets.symmetric(
//                       vertical: 12,
//                       horizontal: 16,
//                     ),
//                     leading: CircleAvatar(
//                       backgroundColor: Colors.blue[600],
//                       child: const Icon(Icons.local_taxi, color: Colors.black),
//                     ),
//                     title: Text(
//                       "From: ${_shortCoord(origin.latitude)}, ${_shortCoord(origin.longitude)}\n"
//                       "To: ${_shortCoord(destination.latitude)}, ${_shortCoord(destination.longitude)}",
//                       style: const TextStyle(fontSize: 14),
//                     ),
//                     subtitle: Text(
//                       _timeAgo(timestamp),
//                       style: TextStyle(color: Colors.grey[700], fontSize: 12),
//                     ),
//                     trailing: Text(
//                       "${ride["price"].toStringAsFixed(2)} ETB",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: Colors.green[700],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  final List<Map<String, dynamic>> mockRideHistory = const [
    {
      "id": "1",
      "origin": LatLng(13.5314766, 39.5116712),
      "destination": LatLng(13.4955118, 39.4886312),
      "src": "Mekelle University",
      "dest": "Hawelti",
      "price": 150.0,
      "timestamp": "2025-09-18 10:20:00",
    },
    {
      "id": "2",
      "origin": LatLng(13.4977, 39.4789),
      "destination": LatLng(13.5230, 39.5005),
      "src": "Kedamay weyane",
      "dest": "Serawat",
      "price": 120.0,
      "timestamp": "2025-09-18 09:00:00",
    },
    {
      "id": "3",
      "origin": LatLng(13.4691, 39.5336),
      "destination": LatLng(13.4955118, 39.4886312),
      "src": "Sheba College",
      "dest": "Adi shimdihun",
      "price": 300.0,
      "timestamp": "2025-09-17 14:30:00",
    },
  ];

  String _timeAgo(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
    if (diff.inHours < 24) return "${diff.inHours} hrs ago";
    return "${diff.inDays} days ago";
  }

  String _shortCoord(double v) => v.toStringAsFixed(3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Ride History",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            // Scrollable list of cards
            Expanded(
              child: ListView.builder(
                itemCount: mockRideHistory.length,
                itemBuilder: (context, index) {
                  final ride = mockRideHistory[index];
                  final timestamp = DateTime.parse(ride["timestamp"]);
                  final origin = ride["origin"] as LatLng;
                  final src = ride["src"];
                  final dest = ride["dest"];
                  final destination = ride["destination"] as LatLng;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Icon / Avatar
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.blue[600],
                          child: const Icon(
                            Icons.local_taxi,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Ride details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                // "From: ${_shortCoord(origin.latitude)}, ${_shortCoord(origin.longitude)}",
                                "From: ${src}",

                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                // "To: ${_shortCoord(destination.latitude)}, ${_shortCoord(destination.longitude)}",
                                "To: ${dest}",

                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _timeAgo(timestamp),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Price
                        // Text(
                        //   "${ride["price"].toStringAsFixed(2)} ETB",
                        //   style: TextStyle(
                        //     fontWeight: FontWeight.bold,
                        //     fontSize: 16,
                        //     color: Colors.green[700],
                        //   ),
                        // ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
