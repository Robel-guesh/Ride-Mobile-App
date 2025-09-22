// lib/widgets/notification_card.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/ride_request.dart';
import '../../controllers/ride_controller.dart';

class NotificationCard extends StatelessWidget {
  final RideRequest request;
  final Future<void> Function(RideRequest)? onAccept;
  final void Function(RideRequest)? onReject;
  final void Function(RideRequest)? onDelete;

  const NotificationCard({
    super.key,
    required this.request,
    this.onAccept,
    this.onReject,
    this.onDelete,
  });

  String _shortCoord(double v) => v.toStringAsFixed(5);

  @override
  Widget build(BuildContext context) {
    final rideController = Get.find<RideController>();

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // compact leading icon box
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.blue[600],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.location_on,
                color: Colors.white,
                size: 24,
              ),
            ),

            const SizedBox(width: 10),

            // info column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "New request — ${request.price.toStringAsFixed(2)} ETB",
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    // "src: ${_shortCoord(request.origin.latitude)}, ${_shortCoord(request.origin.longitude)}",
                    "src: ${request.src}",

                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                  Text(
                    // "Dst: ${_shortCoord(request.destination.latitude)}, ${_shortCoord(request.destination.longitude)}",
                    "Dst: ${request.dest}",

                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 4),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // Accept
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Accept',
                            icon: const Icon(Icons.check_circle, size: 22),
                            color: Colors.green,
                            onPressed: () async {
                              if (onAccept != null) {
                                await onAccept!(request);
                              } else {
                                await rideController.acceptRequest(request);
                              }
                            },
                          ),
                          const Text(
                            "Accept",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      // Reject
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Cancel',
                            icon: const Icon(Icons.block, size: 22),
                            color: Colors.orange,
                            onPressed: () {
                              if (onReject != null) {
                                onReject!(request);
                              } else {
                                rideController.rejectRequest(request);
                              }
                            },
                          ),
                          const Text(
                            "Cancel",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      // Delete
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Delete',
                            icon: const Icon(Icons.delete_outline, size: 22),
                            color: Colors.red,
                            onPressed: () {
                              if (onDelete != null) {
                                onDelete!(request);
                              } else {
                                rideController.deleteRequest(request);
                              }
                            },
                          ),
                          const Text(
                            "Delete",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // small action buttons
          ],
        ),
      ),
    );
  }
}
