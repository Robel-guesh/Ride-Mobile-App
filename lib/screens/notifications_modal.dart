import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../screens/widgets/notification_card.dart';
import '../mock/mock_ride_requests.dart';
import '../controllers/ride_controller.dart';

class NotificationsModal extends StatelessWidget {
  const NotificationsModal({super.key});

  @override
  Widget build(BuildContext context) {
    final rideController = Get.find<RideController>();

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (_, controller) {
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView.builder(
            controller: controller,
            itemCount: mockRideRequests.length,
            itemBuilder: (context, index) {
              final request = mockRideRequests[index];
              return NotificationCard(
                request: request,
                onAccept: (req) async {
                  // ✅ Set destination & fetch route
                  await rideController.acceptRequest(req);
                  Navigator.pop(context); // close modal → MapScreen updates
                },
                onReject: (req) {
                  Get.snackbar("Rejected", "Request ${req.id} rejected");
                },
                onDelete: (req) {
                  Get.snackbar("Deleted", "Request ${req.id} deleted");
                },
              );
            },
          ),
        );
      },
    );
  }
}
