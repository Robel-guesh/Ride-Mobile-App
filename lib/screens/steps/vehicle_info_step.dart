import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class VehicleInfoStep extends StatelessWidget {
  final String type, model, color, number;
  final Function(String, String, String, String) onChanged;

  const VehicleInfoStep({
    super.key,
    required this.type,
    required this.model,
    required this.color,
    required this.number,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final modelCtrl = TextEditingController(text: model);
    final colorCtrl = TextEditingController(text: color);
    final numberCtrl = TextEditingController(text: number);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            initialValue: type,
            decoration: _input('Vehicle Type'),
            items: [
              'Car',
              'Bike',
              'Bajaj',
              'Bicycle',
            ].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (v) =>
                onChanged(v!, modelCtrl.text, colorCtrl.text, numberCtrl.text),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: modelCtrl,
            decoration: _input('Vehicle Model'),
            onChanged: (v) =>
                onChanged(type, v, colorCtrl.text, numberCtrl.text),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: colorCtrl,
            decoration: _input('Vehicle Color'),
            onChanged: (v) =>
                onChanged(type, modelCtrl.text, v, numberCtrl.text),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              final picker = ImagePicker();
              await picker.pickImage(source: ImageSource.gallery);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
            ),
            child: const Text('Upload Vehicle Photo'),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () async {
                final picker = ImagePicker();
                await picker.pickImage(source: ImageSource.gallery);
              },
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.upload_file, color: Colors.grey),
                    SizedBox(width: 10),
                    Text(
                      'Upload Vehicle Document',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              final picker = ImagePicker();
              await picker.pickImage(source: ImageSource.gallery);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
            ),
            child: const Text('Upload Vehicle Document'),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: numberCtrl,
            decoration: _input('Vehicle Number'),
            onChanged: (v) =>
                onChanged(type, modelCtrl.text, colorCtrl.text, v),
          ),
        ],
      ),
    );
  }

  InputDecoration _input(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  );
}
