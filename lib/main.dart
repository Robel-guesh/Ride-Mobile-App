import 'package:flutter/material.dart';
import 'package:get/get.dart'; //
import 'package:nyatrideapp/controllers/token_controller.dart';
import 'package:nyatrideapp/screens/delete_screen.dart';
import 'screens/location_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/otp_screen.dart';
// import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import './login.dart';
import './screens/profile_screen.dart';
import './screens/steps/vehicle.dart';
import './screens/signup_form.dart';
import 'controllers/ride_controller.dart'; //
import 'screens/help_screen.dart';

void main() {
  // Register RideController globally so MapScreen & Notifications can find it
  Get.put(RideController(), permanent: true);
  // Get.put(TokenController(), permanent: true);
  runApp(const RideApp());
}

class RideApp extends StatelessWidget {
  const RideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // 👈 changed from MaterialApp
      debugShowCheckedModeBanner: false,
      title: 'Ride App',
      theme: ThemeData(
        primaryColor: Colors.blue[600],
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue[600]!,
          secondary: const Color(0xFF7B1FA2),
        ),
        useMaterial3: true,
      ),

      initialRoute: '/onboarding',
      // initialRoute: '/location',
      // initialRoute: '/home',
      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/otp': (context) => const OtpScreen(),
        // '/signup': (context) => const SignupScreen(),
        '/signup': (context) => const Signup(),
        '/home': (context) => const HomeScreen(),
        '/signin': (context) => const LoginPage(),
        '/profile': (context) => const ProfilePage(),
        '/vehicle': (context) => const Vehicle(),
        '/location': (context) => const LocationScreen(),
        '/delete': (context) => const DeleteScreen(),
        '/help': (context) => const HelpSupportScreen(),
      },
    );
  }
}
