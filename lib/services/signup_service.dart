// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';

// class SignupService {
//   static String backendUrl = 'https://niyat-ride-va4y.onrender.com';
//   static String apiEndPoint = '/api/driver-auth/signup';
//   static Future<void> submitSignupForm({
//     required String firstName,
//     required String lastName,
//     required String email,
//     required String phoneNumber,
//     required String licenseNumber,
//     required String vehicleModel,
//     required String vehiclePlateNumber,
//     required XFile? frontLicenceImage,
//     required XFile? backLicenceImage,
//     required DateTime? licenseExpirations,
//   }) async {
//     var request = http.MultipartRequest(
//       'POST',
//       Uri.parse('$backendUrl$apiEndPoint'),
//     );
//     print('backend');
//     print(
//       'name:$firstName,last:$lastName,phone:$phoneNumber license:$licenseNumber model:$vehicleModel plate:$vehiclePlateNumber frontLicenceImage: $frontLicenceImage,backLicenceImage: $backLicenceImage,licenseExpirations: $licenseExpirations,',
//     );
//     request.fields['firstName'] = firstName;
//     request.fields['lastName'] = lastName;
//     request.fields['email'] = email;
//     request.fields['phoneNumber'] = phoneNumber;
//     request.fields['licenseNumber'] = licenseNumber;
//     request.fields['vehicleModel'] = vehicleModel;
//     request.fields['vehiclePlateNumber'] = vehiclePlateNumber;
//     request.fields['licenseExpirations'] =
//         licenseExpirations?.toIso8601String() ?? '';

//     if (frontLicenceImage != null) {
//       request.files.add(
//         await http.MultipartFile.fromPath(
//           'frontLicenceImage',
//           frontLicenceImage.path,
//         ),
//       );
//     }

//     if (backLicenceImage != null) {
//       request.files.add(
//         await http.MultipartFile.fromPath(
//           'backLicenceImage',
//           backLicenceImage.path,
//         ),
//       );
//     }

//     var response = await request.send();
//     if (response.statusCode == 200) {
//       print('Signup form submitted successfully');
//     } else {
//       print('Signup form submission failed');
//     }
//   }

//   static Future<void> updateSignupForm({
//     required String firstName,
//     required String lastName,
//     required String email,
//     required String phoneNumber,
//     required String licenseNumber,
//     required String vehicleModel,
//     required String vehiclePlateNumber,
//     required XFile? frontLicenceImage,
//     required XFile? backLicenceImage,
//     required DateTime? licenseExpirations,
//   }) async {
//     var request = http.MultipartRequest(
//       'PUT',
//       Uri.parse('$backendUrl$apiEndPoint'),
//     );
//     print('backend');
//     print(
//       'name:$firstName,last:$lastName,phone:$phoneNumber license:$licenseNumber model:$vehicleModel plate:$vehiclePlateNumber frontLicenceImage: $frontLicenceImage,backLicenceImage: $backLicenceImage,licenseExpirations: $licenseExpirations,',
//     );
//     request.fields['firstName'] = firstName;
//     request.fields['lastName'] = lastName;
//     request.fields['email'] = email;
//     request.fields['phoneNumber'] = phoneNumber;
//     request.fields['licenseNumber'] = licenseNumber;
//     request.fields['vehicleModel'] = vehicleModel;
//     request.fields['vehiclePlateNumber'] = vehiclePlateNumber;
//     request.fields['licenseExpirations'] =
//         licenseExpirations?.toIso8601String() ?? '';

//     if (frontLicenceImage != null) {
//       request.files.add(
//         await http.MultipartFile.fromPath(
//           'frontLicenceImage',
//           frontLicenceImage.path,
//         ),
//       );
//     }

//     if (backLicenceImage != null) {
//       request.files.add(
//         await http.MultipartFile.fromPath(
//           'backLicenceImage',
//           backLicenceImage.path,
//         ),
//       );
//     }

//     var response = await request.send();
//     if (response.statusCode == 200) {
//       print('Signup form updated successfully');
//     } else {
//       print('Signup form submission failed');
//     }
//   }
// }
import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:nyatrideapp/controllers/token_controller.dart';

class SignupService {
  // static String backendUrl = "http://10.242.196.223:8080";
  static String backendUrl = 'https://niyat-ride-va4y.onrender.com';
  static String apiEndPoint = '/api/driver-auth/signup';

  static final tokenController = Get.find<TokenController>();

  static Future<void> submitSignupForm({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String licenseNumber,
    required String vehicleModel,
    required String vehiclePlateNumber,
    required XFile? frontLicenceImage,
    required XFile? backLicenceImage,
    required DateTime? licenseExpirations,
  }) async {
    final url = Uri.parse('$backendUrl$apiEndPoint');

    // Convert images to base64 strings
    String? frontBase64;
    String? backBase64;

    if (frontLicenceImage != null) {
      final frontBytes = await File(frontLicenceImage.path).readAsBytes();
      frontBase64 = base64Encode(frontBytes);
    }

    if (backLicenceImage != null) {
      final backBytes = await File(backLicenceImage.path).readAsBytes();
      backBase64 = base64Encode(backBytes);
    }

    final Map<String, dynamic> body = {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phoneNumber,
      'licenseNumber': licenseNumber,
      'vehicleModel': vehicleModel,
      'vehiclePlateNumber': vehiclePlateNumber,
      'licenseExpirations': licenseExpirations?.toIso8601String() ?? '',
      'frontLicenceImage': frontBase64 ?? '',
      'backLicenceImage': backBase64 ?? '',
    };
    print('frontphoto $frontBase64');
    print('backphoto $backBase64');
    // final response = await http.post(
    //   url,
    //   headers: {'Content-Type': 'application/json','token':"eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI5NjI1OTY5NjIiLCJpYXQiOjE3NTgwMTI2OTksImV4cCI6MTc1ODAxMzI5OX0.ByCHX8MxS4Gog6jWrk-lPUpIOEpZUrC3AGgvFOYnayU"},
    //   body: jsonEncode(body),
    // );
    String token = tokenController.token.value;
    print('token in signup service $token');
    // 'eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI5NjI1OTY5NjIiLCJpYXQiOjE3NTgwOTU1NTAsImV4cCI6MTc1ODA5NjE1MH0.ZQ6_pr_ihGn8Wncc98KN5zl6MzOVIGhEF-2MBquASzA';
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(body),
    );
    print('welcome to ride app');
    print(response.body);
    if (response.statusCode == 200) {
      print('Signup form submitted successfully');
    } else {
      print('Signup form submission failed: ${response.body}');
    }
  }

  static Future<void> updateSignupForm({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String licenseNumber,
    required String vehicleModel,
    required String vehiclePlateNumber,
    required XFile? frontLicenceImage,
    required XFile? backLicenceImage,
    required DateTime? licenseExpirations,
  }) async {
    final url = Uri.parse('$backendUrl$apiEndPoint');

    // Convert images to base64 strings
    String? frontBase64;
    String? backBase64;

    if (frontLicenceImage != null) {
      final frontBytes = await File(frontLicenceImage.path).readAsBytes();
      frontBase64 = base64Encode(frontBytes);
    }

    if (backLicenceImage != null) {
      final backBytes = await File(backLicenceImage.path).readAsBytes();
      backBase64 = base64Encode(backBytes);
    }

    final Map<String, dynamic> body = {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phoneNumber,
      'licenseNumber': licenseNumber,
      'vehicleModel': vehicleModel,
      'vehiclePlateNumber': vehiclePlateNumber,
      'licenseExpirations': licenseExpirations?.toIso8601String() ?? '',
      'frontLicenceImageBase64': frontBase64 ?? '',
      'backLicenceImageBase64': backBase64 ?? '',
    };

    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      print('Signup form updated successfully');
    } else {
      print('Signup update failed: ${response.body}');
    }
  }
}
