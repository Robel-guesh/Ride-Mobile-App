import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../controllers/driver_controller.dart';
import '../services/signup_service.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final signupService = SignupService();
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>(debugLabel: 'signupForm');

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final licenseNumberController = TextEditingController();
  final vehicleModelController = TextEditingController();
  final vehiclePlateController = TextEditingController();
  final licenseExpirationController = TextEditingController();

  DateTime? licenseExpirations;
  XFile? frontLicenceImage;
  XFile? backLicenceImage;

  late DriverController driverController;

  @override
  void initState() {
    super.initState();
    driverController = Get.find<DriverController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;

      // Phone number from args or saved controller
      final phoneNumber =
          args?['phoneNumber'] as String? ?? driverController.phoneNumber.value;
      phoneNumberController.text = phoneNumber;

      // Prefill fields if already registered
      if (driverController.isRegistered.value) {
        firstNameController.text = driverController.firstName.value;
        lastNameController.text = driverController.lastName.value;
        emailController.text = driverController.email.value;
        licenseNumberController.text = driverController.licenseNumber.value;
        vehicleModelController.text = driverController.vehicleModel.value;
        vehiclePlateController.text = driverController.vehiclePlateNumber.value;
        licenseExpirationController.text =
            driverController.licenseExpiration.value != null
            ? DateFormat(
                'yyyy-MM-dd',
              ).format(driverController.licenseExpiration.value!)
            : '';

        licenseExpirations = driverController.licenseExpiration.value;
        frontLicenceImage = driverController.frontLicenceImage.value;
        backLicenceImage = driverController.backLicenceImage.value;
      }
    });
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    licenseNumberController.dispose();
    vehicleModelController.dispose();
    vehiclePlateController.dispose();
    licenseExpirationController.dispose();
    super.dispose();
  }

  Future<void> pickImage(bool isFront) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (isFront) {
          frontLicenceImage = pickedFile;
        } else {
          backLicenceImage = pickedFile;
        }
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: licenseExpirations ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        licenseExpirations = picked;
        licenseExpirationController.text = DateFormat(
          'yyyy-MM-dd',
        ).format(picked);
      });
    }
  }

  void submitForm() async {
    Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);

    if (_formKey.currentState!.validate()) {
      final data = {
        'firstName': firstNameController.text,
        'lastName': lastNameController.text,
        'email': emailController.text,
        'phoneNumber': phoneNumberController.text,
        'licenseNumber': licenseNumberController.text,
        'vehicleModel': vehicleModelController.text,
        'vehiclePlateNumber': vehiclePlateController.text,
        'licenseExpiration': licenseExpirations,
        'frontLicenceImage': frontLicenceImage,
        'backLicenceImage': backLicenceImage,
      };

      if (driverController.isRegistered.value) {
        driverController.updateDriver(data);
        await SignupService.updateSignupForm(
          firstName: firstNameController.text,
          lastName: lastNameController.text,
          email: emailController.text,
          phoneNumber: phoneNumberController.text,
          licenseNumber: licenseNumberController.text,
          vehicleModel: vehicleModelController.text,
          vehiclePlateNumber: vehiclePlateController.text,
          frontLicenceImage: frontLicenceImage,
          backLicenceImage: backLicenceImage,
          licenseExpirations: licenseExpirations,
        );
        // Success snackbar
        Get.snackbar(
          "Success",
          "Profile updated successfully",
          snackPosition: SnackPosition.BOTTOM,
        );

        // ✅ Only navigate after success
        Future.delayed(const Duration(seconds: 2), () {
          Get.offAllNamed('/home');
        });
      } else {
        driverController.createDriver(data);
        await SignupService.submitSignupForm(
          firstName: firstNameController.text,
          lastName: lastNameController.text,
          email: emailController.text,
          phoneNumber: phoneNumberController.text,
          licenseNumber: licenseNumberController.text,
          vehicleModel: vehicleModelController.text,
          vehiclePlateNumber: vehiclePlateController.text,
          frontLicenceImage: frontLicenceImage,
          backLicenceImage: backLicenceImage,
          licenseExpirations: licenseExpirations,
        );
        // Success snackbar
        Get.snackbar(
          "Success",
          "Account created successfully",
          snackPosition: SnackPosition.BOTTOM,
        );

        // ✅ Only navigate after success
        Future.delayed(const Duration(seconds: 2), () {
          Get.offAllNamed('/home');
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Obx(
          () => Text(
            driverController.isRegistered.value ? 'Edit Profile' : 'Sign Up',
          ),
        ),
        backgroundColor: Colors.blue[600],
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // Step Indicator
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStepIndicator(
                    0,
                    'Personal',
                    Icons.person,
                    () => setState(() => _currentStep = 0),
                  ),
                  _buildStepConnector(),
                  _buildStepIndicator(
                    1,
                    'Vehicle',
                    Icons.directions_car,
                    () => setState(() => _currentStep = 1),
                  ),
                  _buildStepConnector(),
                  _buildStepIndicator(
                    2,
                    'License',
                    Icons.badge,
                    () => setState(() => _currentStep = 2),
                  ),
                ],
              ),
            ),
            // Step Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: _buildStepContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label, IconData icon, onTap) {
    bool isActive = _currentStep >= step;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: isActive ? Colors.blue[600] : Colors.grey[300],
            child: Icon(
              icon,
              size: 30,
              color: isActive ? Colors.white : Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? Colors.blue[600] : Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepConnector() {
    return Expanded(child: Container(height: 2, color: Colors.grey[300]));
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return Column(
          children: [
            _buildTextField("First Name", firstNameController, true),
            const SizedBox(height: 18),
            _buildTextField("Last Name", lastNameController, true),
            const SizedBox(height: 18),
            _buildTextField(
              "Email",
              emailController,
              false,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: phoneNumberController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Phone Number",
                // border: const OutlineInputBorder(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(
                    color: Colors.grey.shade100, // border color
                    width: 1.0, // border thickness
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                  borderSide: BorderSide(
                    color: Colors.blue.shade600, // color when not focused
                    width: 1.5, // thickness when not focused
                  ),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 18),
            _buildNavigationButtons(),
          ],
        );
      case 1:
        return Column(
          children: [
            _buildTextField("Vehicle Model", vehicleModelController, true),
            const SizedBox(height: 18),
            _buildTextField(
              "Vehicle Plate Number",
              vehiclePlateController,
              true,
            ),
            const SizedBox(height: 18),
            _buildNavigationButtons(),
          ],
        );
      case 2:
        return Column(
          children: [
            _buildTextField("License Number", licenseNumberController, true),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () => _selectDate(context),
              child: AbsorbPointer(
                child: _buildTextField(
                  "License Expiration",
                  licenseExpirationController,
                  true,
                ),
              ),
            ),
            const SizedBox(height: 18),
            _buildUploadCard(
              "Upload Front License",
              Icons.upload_file,
              frontLicenceImage != null,
              () => pickImage(true),
            ),
            const SizedBox(height: 18),
            _buildUploadCard(
              "Upload Back License",
              Icons.upload_file,
              backLicenceImage != null,
              () => pickImage(false),
            ),
            const SizedBox(height: 18),
            _buildNavigationButtons(isLastStep: true),
          ],
        );
      default:
        return Container();
    }
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    bool isRequired, {
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,

      decoration: InputDecoration(
        labelText: label,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.0),
          borderSide: BorderSide(
            color: Colors.grey.shade100, // border color
            width: 1.0, // border thickness
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.0),
          borderSide: BorderSide(
            color: Colors.blue.shade600, // color when not focused
            width: 1.5, // thickness when not focused
          ),
        ),
        filled: true,
        fillColor: Colors.white,
        isDense: true,

        // contentPadding: EdgeInsets.symmetric(vertical: 10),
      ),
      keyboardType: keyboardType,
      validator: isRequired
          ? (value) => value!.isEmpty ? "Please enter $label" : null
          : null,
    );
  }

  Widget _buildUploadCard(
    String label,
    IconData icon,
    bool isUploaded,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(5.0),
          color: isUploaded ? Colors.green[100] : Colors.grey[100],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue[600]),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            if (isUploaded) const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons({bool isLastStep = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (_currentStep > 0)
          ElevatedButton(
            onPressed: () => setState(() => _currentStep--),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[300],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
            child: const Text("Back", style: TextStyle(color: Colors.black)),
          ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              if (isLastStep) {
                submitForm();
              } else {
                setState(() => _currentStep++);
              }
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue[600],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
          child: Text(
            isLastStep ? "Submit" : "Next",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
