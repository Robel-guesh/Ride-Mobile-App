import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class DriverController extends GetxController {
  var isRegistered = false.obs; // true if driver exists
  var id = ''.obs;
  var isOnline = false.obs; // true if driver is online
  var firstName = ''.obs;
  var lastName = ''.obs;
  var email = ''.obs;
  var phoneNumber = ''.obs;
  var licenseNumber = ''.obs;
  var vehicleModel = ''.obs;
  var vehiclePlateNumber = ''.obs;
  // var licenseExpiration = DateTime.now().obs;
  var licenseExpiration = Rxn<DateTime>();
  var frontLicenceImage = Rx<XFile?>(null);
  var backLicenceImage = Rx<XFile?>(null);

  /// Call this when user signs up for the first time
  void createDriver(Map<String, dynamic> data) {
    firstName.value = data['firstName'];
    id.value = data['id'];
    lastName.value = data['lastName'];
    isOnline.value = data['isOnline'] ?? false;
    email.value = data['email'];
    phoneNumber.value = data['phoneNumber'];
    licenseNumber.value = data['licenseNumber'];
    vehicleModel.value = data['vehicleModel'];
    vehiclePlateNumber.value = data['vehiclePlateNumber'];
    licenseExpiration.value = data['licenseExpiration'];
    frontLicenceImage.value = data['frontLicenceImage'];
    backLicenceImage.value = data['backLicenceImage'];
    isRegistered.value = true;
  }

  /// Call this when updating existing driver profile
  void updateDriver(Map<String, dynamic> data) {
    if (data['firstName'] != null) firstName.value = data['firstName'];
    if (data['lastName'] != null) lastName.value = data['lastName'];
    if (data['isOnline'] != null) isOnline.value = data['isOnline'];
    if (data['id'] != null) id.value = data['id'];
    if (data['email'] != null) email.value = data['email'];
    if (data['licenseNumber'] != null)
      licenseNumber.value = data['licenseNumber'];
    if (data['vehicleModel'] != null) vehicleModel.value = data['vehicleModel'];
    if (data['vehiclePlateNumber'] != null)
      vehiclePlateNumber.value = data['vehiclePlateNumber'];
    if (data['licenseExpiration'] != null)
      licenseExpiration.value = data['licenseExpiration'];
    if (data['frontLicenceImage'] != null)
      frontLicenceImage.value = data['frontLicenceImage'];
    if (data['backLicenceImage'] != null)
      backLicenceImage.value = data['backLicenceImage'];
  }
}
