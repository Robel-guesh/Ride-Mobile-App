import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PersonalInfoStep extends StatelessWidget {
  final String name;
  final String sex;
  final DateTime? birthDate;
  final String phoneNumber;
  final Function(String, String, DateTime?) onChanged;

  const PersonalInfoStep({
    super.key,
    required this.name,
    required this.sex,
    required this.birthDate,
    required this.phoneNumber,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: name);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: _input('Full Name'),
            onChanged: (v) => onChanged(v, sex, birthDate),
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(
            initialValue: sex,
            decoration: _input('Sex'),
            items: [
              'Male',
              'Female',
              'Other',
            ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => onChanged(nameController.text, v!, birthDate),
          ),
          const SizedBox(height: 20),
          TextField(
            readOnly: true,
            controller: TextEditingController(
              text: birthDate != null
                  ? DateFormat('yyyy-MM-dd').format(birthDate!)
                  : '',
            ),
            decoration: _input('Birth Date').copyWith(
              suffixIcon: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    onChanged(nameController.text, sex, date);
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: TextEditingController(text: phoneNumber),
            readOnly: true,
            decoration: _input('Phone Number'),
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
