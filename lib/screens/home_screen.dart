import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'menu_screens/map_screen.dart';
import 'menu_screens/wallet_screen.dart';
import 'menu_screens/history_screen.dart';
import 'menu_screens/earnings_screen.dart';
import 'menu_screens/settings_screen.dart';
import './profile_screen.dart';
import '../controllers/ride_controller.dart';
import 'notifications_modal.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    MapScreen(),
    WalletScreen(),
    HistoryScreen(),
    EarningsScreen(),
    SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    Get.put(RideController()); // Inject controller once
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Nyat Ride"),
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            showGeneralDialog(
              context: context,
              barrierDismissible: true, // tap outside to close
              barrierLabel: "Menu",
              barrierColor: Colors.black54, // optional dim background
              transitionDuration: const Duration(milliseconds: 300),
              pageBuilder: (_, __, ___) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onHorizontalDragEnd: (details) {
                      // swipe left to close
                      if (details.primaryVelocity != null &&
                          details.primaryVelocity! < 0) {
                        Navigator.of(context).pop();
                      }
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.80,
                      height: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(20),
                        ),
                      ),
                      child: const ProfilePage(removeAppBar: true),
                    ),
                  ),
                );
              },
              transitionBuilder: (_, anim, __, child) {
                return SlideTransition(
                  position: Tween(
                    begin: const Offset(-1, 0),
                    end: Offset.zero,
                  ).animate(anim),
                  child: child,
                );
              },
            );

            // showGeneralDialog(
            //   context: context,
            //   barrierDismissible: true,
            //   barrierLabel: "Menu",
            //   transitionDuration: const Duration(milliseconds: 300),
            //   pageBuilder: (_, __, ___) {
            //     return Align(
            //       alignment: Alignment.centerLeft,
            //       child: Container(
            //         width: MediaQuery.of(context).size.width * 0.80,
            //         height: double.infinity,
            //         decoration: const BoxDecoration(
            //           color: Colors.white,
            //           borderRadius: BorderRadius.horizontal(
            //             right: Radius.circular(20),
            //           ),
            //         ),
            //         child: const ProfilePage(removeAppBar: true),
            //       ),
            //     );
            //   },
            //   transitionBuilder: (_, anim, __, child) {
            //     return SlideTransition(
            //       position: Tween(
            //         begin: const Offset(-1, 0),
            //         end: Offset.zero,
            //       ).animate(anim),
            //       child: child,
            //     );
            //   },
            // );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => const NotificationsModal(),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue[600],
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "Wallet",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: "Earnings",
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.settings),
          //   label: "Settings",
          // ),
        ],
      ),
    );
  }
}
