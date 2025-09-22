import '../models/notification_model.dart';

final List<NotificationModel> mockNotifications = [
  NotificationModel(
    id: "1",
    title: "Ride Confirmed 🚖",
    message: "Your ride from Mekelle University to Piazza has been confirmed.",
    timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
  ),
  NotificationModel(
    id: "2",
    title: "Driver Arrived ✅",
    message: "Your driver has arrived at the pickup point.",
    timestamp: DateTime.now().subtract(const Duration(hours: 1)),
  ),
  NotificationModel(
    id: "3",
    title: "New Offer 🎉",
    message: "Get 20% off on your next ride in Mekelle city!",
    timestamp: DateTime.now().subtract(const Duration(days: 1)),
  ),
];
