import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';

class DriverInfoStep extends StatelessWidget {
  final String licenseExpiry;
  final Function(String) onChanged;

  const DriverInfoStep({
    super.key,
    required this.licenseExpiry,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: licenseExpiry);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () async {
              final picker = ImagePicker();
              await picker.pickImage(source: ImageSource.gallery);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
            ),
            child: const Text('Upload Driving License Photo'),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              labelText: 'License Expiry Date',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              suffixIcon: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                  );
                  if (date != null) {
                    onChanged(DateFormat('yyyy-MM-dd').format(date));
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
