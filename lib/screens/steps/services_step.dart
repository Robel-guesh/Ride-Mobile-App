import 'package:flutter/material.dart';

class ServicesStep extends StatelessWidget {
  final Map<String, bool> services;
  final Function(Map<String, bool>) onChanged;

  const ServicesStep({
    super.key,
    required this.services,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            'Select Services',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ...services.keys.map((service) {
            return Card(
              elevation: 2,
              child: ListTile(
                leading: Icon(
                  service == 'Ride'
                      ? Icons.directions_car
                      : Icons.local_shipping,
                  color: Theme.of(context).primaryColor,
                ),
                title: Text(service),
                trailing: Switch(
                  value: services[service]!,
                  onChanged: (v) {
                    final updated = {...services, service: v};
                    onChanged(updated);
                  },
                  activeThumbColor: Theme.of(context).primaryColor,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
