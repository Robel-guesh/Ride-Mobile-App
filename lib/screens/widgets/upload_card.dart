import 'package:flutter/material.dart';

class UploadCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isUploaded;
  final VoidCallback onTap;

  const UploadCard({
    required this.label,
    required this.icon,
    required this.isUploaded,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(5),
          side: BorderSide(
            color: isUploaded ? Colors.blue[600]! : Colors.grey[400]!,
            width: 1,
          ),
        ),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Icon(
                icon,
                size: 30,
                color: isUploaded ? Colors.blue[600] : Colors.grey,
              ),
              const SizedBox(height: 10),
              Text(
                isUploaded ? 'Uploaded' : label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
