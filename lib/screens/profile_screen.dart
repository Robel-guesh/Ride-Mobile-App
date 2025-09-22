import 'package:flutter/material.dart';
import 'package:nyatrideapp/controllers/driver_controller.dart';
import '../screens/widgets/list_widget.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  final bool removeAppBar;

  const ProfilePage({super.key, this.removeAppBar = false});

  @override
  Widget build(BuildContext context) {
    final driverController = Get.find<DriverController>();
    String name = driverController.firstName.value.isNotEmpty
        ? driverController.firstName.value
        : 'Robel Guesh Tshehaye';
    String phone = '+251 9 43 66 76 42';
    String profilePhoto = 'assets/profile.png';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: removeAppBar
          ? null
          : AppBar(
              title: const Text("Profile"),
              backgroundColor: Colors.blue[600],
              centerTitle: true,
            ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          // Profile Section
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(profilePhoto),
                ),
                const SizedBox(height: 12),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  phone,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Settings Section
          const Divider(),

          // ✅ Online Status Toggle
          Obx(
            () => SwitchListTile(
              title: const Text(
                "Online Status",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                driverController.isOnline.value
                    ? "You are Online"
                    : "You are Offline",
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
              activeColor: Colors.green[600],
              value: driverController.isOnline.value,
              onChanged: (val) {
                driverController.isOnline.value = val;
                // Optional: push status to server here
              },
            ),
          ),

          MyListWidget(
            Icons.edit,
            "Edit Profile",
            "Change your name & bio",
            () {
              Navigator.pushNamed(context, '/signup');
            },
          ),
          // MyListWidget(
          //   Icons.delete_outline,
          //   "Delete Account",
          //   "Remove your data",
          //   () {
          //     Navigator.pushNamed(context, '/delete');
          //   },
          // ),
          MyListWidget(Icons.help_outline, "Help", "FAQ & Support", () {
            Navigator.pushNamed(context, '/help');
          }),

          const Divider(),
          Align(
            alignment: Alignment.bottomCenter,
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                "Logout",
                style: TextStyle(fontSize: 14, color: Colors.red),
              ),
              onTap: () {
                Navigator.pushNamed(context, '/login');
              },
            ),
          ),
        ],
      ),
    );
  }
}
