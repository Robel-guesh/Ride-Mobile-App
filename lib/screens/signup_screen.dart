import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/signup_service.dart';
import 'package:intl/intl.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>(debugLabel: 'signupForm');

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  late final phoneNumberController; // Initialized in initState
  final licenseNumberController = TextEditingController();
  final vehicleModelController = TextEditingController();
  final vehiclePlateController = TextEditingController();
  final licenseExpirationController = TextEditingController();

  String firstName = '';
  String lastName = '';
  String email = '';
  late String phoneNumber; // Initialized in initState
  String licenseNumber = '';
  String vehicleModel = '';
  String vehiclePlateNumber = '';
  DateTime? licenseExpirations;
  XFile? frontLicenceImage;
  XFile? backLicenceImage;

  @override
  void initState() {
    super.initState();
    // Retrieve phoneNumber from route arguments
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    phoneNumber = args['phoneNumber'] as String;
    phoneNumberController = TextEditingController(text: phoneNumber);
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
    if (picked != null && picked != licenseExpirations) {
      setState(() {
        licenseExpirations = picked;
        licenseExpirationController.text = DateFormat(
          'yyyy-MM-dd',
        ).format(picked);
      });
    }
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      SignupService.submitSignupForm(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
        licenseNumber: licenseNumber,
        vehicleModel: vehicleModel,
        vehiclePlateNumber: vehiclePlateNumber,
        frontLicenceImage: frontLicenceImage,
        backLicenceImage: backLicenceImage,
        licenseExpirations: licenseExpirations,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Sign Up'),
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
                    Colors.blue[600]!,
                  ),
                  _buildStepConnector(),
                  _buildStepIndicator(
                    1,
                    'Vehicle',
                    Icons.directions_car,
                    Colors.blue[600]!,
                  ),
                  _buildStepConnector(),
                  _buildStepIndicator(
                    2,
                    'License',
                    Icons.badge,
                    Colors.blue[600]!,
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

  Widget _buildStepIndicator(
    int step,
    String label,
    IconData icon,
    Color activeColor,
  ) {
    bool isActive = _currentStep >= step;
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: isActive ? activeColor : Colors.grey[300],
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
            color: isActive ? activeColor : Colors.grey[200],
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector() {
    return Expanded(child: Container(height: 2, color: Colors.grey[300]));
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              'First Name',
              firstNameController,
              (value) => firstName = value,
              true,
            ),
            const SizedBox(height: 18),
            _buildTextField(
              'Last Name',
              lastNameController,
              (value) => lastName = value,
              true,
            ),
            const SizedBox(height: 18),
            _buildTextField(
              'Email',
              emailController,
              (value) => email = value,
              true,
              TextInputType.emailAddress,
            ),
            const SizedBox(height: 18),
            _buildTextField(
              'Phone Number',
              phoneNumberController,
              (value) => phoneNumber = value,
              true,
              TextInputType.phone,
            ),
            const SizedBox(height: 18),
            _buildNavigationButtons(),
          ],
        );
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              'Vehicle Model',
              vehicleModelController,
              (value) => vehicleModel = value,
              true,
            ),
            const SizedBox(height: 18),
            _buildTextField(
              'Vehicle Plate Number',
              vehiclePlateController,
              (value) => vehiclePlateNumber = value,
              true,
            ),
            const SizedBox(height: 18),
            _buildNavigationButtons(),
          ],
        );
      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              'License Number',
              licenseNumberController,
              (value) => licenseNumber = value,
              true,
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () => _selectDate(context),
              child: AbsorbPointer(
                child: _buildTextField(
                  'License Expiration (YYYY-MM-DD)',
                  licenseExpirationController,
                  (_) {}, // No onChanged needed since date picker handles it
                  true,
                  TextInputType.datetime,
                ),
              ),
            ),
            const SizedBox(height: 18),
            _buildUploadCard(
              'Upload Front License',
              Icons.upload_file,
              frontLicenceImage != null,
              () => pickImage(true),
            ),
            const SizedBox(height: 18),
            _buildUploadCard(
              'Upload Back License',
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
    Function(String) onChanged,
    bool isRequired, [
    TextInputType? keyboardType,
  ]) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        filled: true,
        fillColor: Colors.grey[100],
      ),
      keyboardType: keyboardType,
      validator: isRequired
          ? (value) => value!.isEmpty ? 'Please enter $label' : null
          : null,
      onChanged: onChanged,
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
            child: const Text('Back', style: TextStyle(color: Colors.black)),
          ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              if (isLastStep) {
                submitForm();
              } else {
                setState(() {
                  _currentStep++;
                });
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
            isLastStep ? 'Submit' : 'Next',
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
