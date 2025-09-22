import 'package:flutter/material.dart';
import './widgets/notification_card.dart';
import '../mock/mock_ride_requests.dart';

class NotificationListScreen extends StatelessWidget {
  const NotificationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ride Requests")),
      body: ListView.builder(
        itemCount: mockRideRequests.length,
        itemBuilder: (context, index) {
          final request = mockRideRequests[index];
          return NotificationCard(request: request);
        },
      ),
    );
  }
}
