import 'package:flutter/material.dart';

Widget MyListWidget(IconData icon, String title, String subtitle, onTap) {
  return ListTile(
    leading: Icon(icon, color: Colors.blue[600]),
    title: Text(title, style: TextStyle(color: Colors.grey[900], fontSize: 14)),
    subtitle: Text(
      subtitle,
      style: TextStyle(color: Colors.grey[600], fontSize: 12),
    ),
    // trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    onTap: onTap,
  );
}
