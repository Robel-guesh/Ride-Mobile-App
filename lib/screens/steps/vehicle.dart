import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../widgets/vehicle_card.dart';
import '../widgets/upload_card.dart';
import '../widgets/text_widget.dart';
import '../../services/auth_service.dart';

class Vehicle extends StatefulWidget {
  const Vehicle({super.key});

  @override
  State<Vehicle> createState() => _VehicleState();
}

class _VehicleState extends State<Vehicle> {
  final vehicleNameController = TextEditingController();
  final vehicleModelController = TextEditingController();
  final vehicleColorController = TextEditingController();
  final vehicleNumberController = TextEditingController();
  final vehiclePlateController = TextEditingController();

  String vehicleColor = '';
  String vehicleModel = '';
  String vehicleName = '';
  String vehicleNumber = '';
  String vehiclePlate = '';
  String selectedVehicle = 'Car';
  XFile? vehicleDocument;
  XFile? vehiclePhoto;

  // Pick image for document or photo
  Future<void> pickImage(bool isDocument) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (isDocument) {
          vehicleDocument = pickedFile;
        } else {
          vehiclePhoto = pickedFile;
        }
      });
    }
  }

  // Submit the form data (form data service can be used here)
  void submitForm() {
    AuthService.submitVehicle(
      selectedVehicle,
      vehicleName,
      vehicleModel,
      vehicleColor,
      vehicleNumber,
      vehiclePlate,
      vehicleDocument,
      vehiclePhoto,
    );
    print(
      'type:$selectedVehicle name: $vehicleName model:$vehicleModel color:$vehicleColor number:$vehicleNumber plate:$vehiclePlate document:$vehicleDocument photo:$vehiclePhoto',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 18),
            // Horizontal scrollable container for vehicle selection
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Select Your Vehicle Type',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  VehicleCard(
                    label: 'Car',
                    icon: Icons.car_crash_outlined,
                    isSelected: selectedVehicle == 'Car',
                    onTap: () {
                      setState(() {
                        selectedVehicle = 'Car';
                      });
                    },
                  ),
                  // const SizedBox(width: 20),
                  VehicleCard(
                    label: 'Bike',
                    icon: Icons.bike_scooter_rounded,
                    isSelected: selectedVehicle == 'Bike',
                    onTap: () {
                      setState(() {
                        selectedVehicle = 'Bike';
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // Text Fields for Vehicle Information
            myTextField('Vehicle Name', vehicleNameController, (value) {
              setState(() {
                vehicleName = value;
              });
            }),
            const SizedBox(height: 18),
            myTextField('Vehicle Model', vehicleModelController, (value) {
              setState(() {
                vehicleModel = value;
              });
            }),
            const SizedBox(height: 18),
            myTextField('Vehicle Color', vehicleColorController, (value) {
              setState(() {
                vehicleColor = value;
              });
            }),
            const SizedBox(height: 18),
            myTextField('Vehicle Number', vehicleNumberController, (value) {
              setState(() {
                vehicleNumber = value;
              });
            }),
            const SizedBox(height: 18),
            myTextField('Vehicle Plate Number', vehiclePlateController, (
              value,
            ) {
              setState(() {
                vehiclePlate = value;
              });
            }),
            const SizedBox(height: 18),
            // Vehicle Document Card
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UploadCard(
                        label: 'Upload Document',
                        icon: Icons.upload_file,
                        isUploaded: vehicleDocument != null,
                        onTap: () => pickImage(true),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: UploadCard(
                        label: 'Upload Photo',
                        icon: Icons.photo_camera,
                        isUploaded: vehiclePhoto != null,
                        onTap: () => pickImage(false),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Vehicle Photo Card
            const SizedBox(height: 18),
            // Submit Button
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: submitForm,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow[600],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    child: const Text(
                      'Submit',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
