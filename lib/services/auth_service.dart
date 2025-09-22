import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import 'package:nyatrideapp/controllers/driver_controller.dart';
import 'package:nyatrideapp/controllers/token_controller.dart';

class AuthService {
  static final String _token = '';
  final driverController = Get.find<DriverController>();
  final tokenController = Get.find<TokenController>();
  static String backendUrl =
      // 'https://admin.drtesfadermatologyclinic.com'; // Made static
      "https://niyat-ride-1-q0om.onrender.com";
  String? userName = '';

  Future<bool> login(String email, String password) async {
    final url = Uri.parse('$backendUrl/users/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    Map<String, dynamic> data = jsonDecode(response.body);
    String token = data['token'];
    Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
    print(decodedToken);

    if (response.statusCode == 200) {
      // Successful login
      return true;
    } else {
      // Login failed
      return false;
    }
  }

  Future<String> getAllServices() async {
    final url = Uri.parse('$backendUrl/service');
    final response = await http.get(
      url,
      headers: {'Content-Type': 'application/json', 'Authorization': _token},
    );

    if (response.statusCode == 200) {
      // Successful fetch
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.toString();
    } else {
      // Fetch failed
      throw Exception('Failed to load services');
    }
  }

  Future<bool?> requestOtp(String phoneNumber) async {
    print(phoneNumber);
    final url = Uri.parse(
      // "http://10.242.196.223:8080/api/driver-auth/request-otp?phoneNumber=$phoneNumber",
      "https://niyat-ride-va4y.onrender.com/api/driver-auth/request-otp?phoneNumber=$phoneNumber",
    );

    final response = await http.post(
      url,
      // headers: {'Content-Type': 'application/json'},
      // body: {'phoneNumber': phoneNumber},
    );

    // print('status');
    // print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      // print('now');
      return true;
    } else {
      return false;
    }
  }

  Future<bool?> verifyOtp(String phoneNumber, String otp) async {
    print('verifying otp for $phoneNumber with otp $otp');
    final url = Uri.parse(
      // "http://10.242.196.223:8080/api/driver-auth/verify-otp?phoneNumber=$phoneNumber&otp=$otp",
      "https://niyat-ride-va4y.onrender.com/api/driver-auth/verify-otp?phoneNumber=$phoneNumber&otp=$otp",
    );
    try {
      final response = await http.post(
        url,
        // body: {'phoneNumber': phoneNumber, 'otp': otp},
      );

      print(response.body);
      print(response.statusCode);
      final decododedResponseData = jsonDecode(response.body);
      tokenController.setToken(decododedResponseData['token']);
      // Default data in case backend sends nothing or incomplete
      // final Map<String, dynamic> defaultData = {
      //   'firstName': 'Robel',
      //   'lastName': 'Guesh',
      //   'email': 'robel.guesh@example.com',
      //   'phoneNumber': phoneNumber,
      //   'licenseNumber': 'DL123456789',
      //   'vehicleModel': 'Toyota Corolla 2020',
      //   'vehiclePlateNumber': 'ABC-1234',
      //   'licenseExpiration': '2027-12-31',
      //   'frontLicenceImage': 'assets/front_license.jpg',
      //   'backLicenceImage': 'assets/back_license.jpg',
      // };

      Map<String, dynamic> responseData = {};

      if (response.statusCode == 200 && response.body.isNotEmpty) {
        final Map<String, dynamic> backendData = jsonDecode(
          response.body,
        )['driver']; // Assuming backend returns a 'driver' object
        // Merge backend data with defaultData
        // responseData = {...defaultData, ...backendData};
        responseData = {...backendData};
        print('resdata $responseData');
        if (backendData['registered'] == true) {
          // Update controller with safe defaults
          driverController.firstName.value = responseData['firstName'] ?? '';
          driverController.id.value = responseData['id'] ?? '';
          driverController.isOnline.value = responseData['isOnline'] ?? false;
          driverController.lastName.value = responseData['lastName'] ?? '';
          driverController.email.value = responseData['email'] ?? '';
          driverController.phoneNumber.value =
              responseData['phoneNumber'] ?? '';
          driverController.licenseNumber.value =
              responseData['licenseNumber'] ?? '';
          driverController.vehicleModel.value =
              responseData['vehicleModel'] ?? '';
          driverController.vehiclePlateNumber.value =
              responseData['vehiclePlateNumber'] ?? '';
          driverController.licenseExpiration.value =
              (responseData['licenseExpiration'] != null &&
                  responseData['licenseExpiration'].isNotEmpty)
              ? DateTime.tryParse(responseData['licenseExpiration'])
              : null;
          driverController.frontLicenceImage.value =
              responseData['frontLicenceImage'] ?? '';
          driverController.backLicenceImage.value =
              responseData['backLicenceImage'] ?? '';

          return true;
        } else {
          print('not registered');
          return false;
        }
      }
    } catch (e) {
      print('Error verifying OTP: $e');

      // // Use default data if API call fails
      // driverController.firstName.value = 'Robel';
      // driverController.lastName.value = 'Guesh';
      // driverController.email.value = 'robel.guesh@example.com';
      // driverController.phoneNumber.value = phoneNumber;
      // driverController.licenseNumber.value = 'DL123456789';
      // driverController.vehicleModel.value = 'Toyota Corolla 2020';
      // driverController.vehiclePlateNumber.value = 'ABC-1234';
      // driverController.licenseExpiration.value = DateTime.tryParse(
      //   '2027-12-31',
      // );
      // driverController.frontLicenceImage.value = null;
      // driverController.backLicenceImage.value = null;

      return false;
    }
    return null;
  }

  static Future<void> submitVehicle(
    String vehicleType,
    String vehicleName,
    String vehicleModel,
    String vehicleColor,
    String vehicleNumber,
    String vehiclePlate,
    XFile? vehicleDocument,
    XFile? vehiclePhoto,
  ) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$backendUrl/api/vehicle'), // Static access
    );
    print(
      'type:$vehicleType name: $vehicleName model:$vehicleModel color:$vehicleColor number:$vehicleNumber plate:$vehiclePlate document:$vehicleDocument photo:$vehiclePhoto',
    );
    request.fields['vehicleType'] = vehicleType;
    request.fields['vehicleName'] = vehicleName;

    request.fields['vehicleModel'] = vehicleModel;
    request.fields['vehicleColor'] = vehicleColor;
    request.fields['vehicleNumber'] = vehicleNumber;
    request.fields['vehiclePlate'] = vehiclePlate;

    if (vehicleDocument != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          'vehicleDocument',
          vehicleDocument.path,
        ),
      );
    }

    if (vehiclePhoto != null) {
      request.files.add(
        await http.MultipartFile.fromPath('vehiclePhoto', vehiclePhoto.path),
      );
    }

    var response = await request.send();
    if (response.statusCode == 200) {
      print('Form submitted successfully');
    } else {
      print('Form submission failed');
    }
  }
}
