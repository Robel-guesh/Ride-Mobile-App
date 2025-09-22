import 'package:flutter/material.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Total Earnings Card
          Card(
            color: Colors.blue[600],
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: const [
                  Text(
                    "Total Earnings",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,

                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "12,350 ETB",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Summary Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _summaryBox("Today", "450 ETB"),
              _summaryBox("This Week", "2,800 ETB"),
              _summaryBox("This Month", "9,100 ETB"),
            ],
          ),

          const SizedBox(height: 10),

          // Recent Trips Title
          const Text(
            "Recent Trips",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // Recent Trips List
          Expanded(
            child: ListView(
              children: const [
                _tripTile("Ride to Airport", "350 ETB", "Today"),
                _tripTile("Ride to Downtown", "150 ETB", "Yesterday"),
                _tripTile("Ride to University", "200 ETB", "2 days ago"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Helper widget for summary boxes
Widget _summaryBox(String title, String value) {
  return Expanded(
    child: Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue[600],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// Helper widget for trip tiles
class _tripTile extends StatelessWidget {
  final String title;
  final String amount;
  final String date;

  const _tripTile(this.title, this.amount, this.date);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue[600],
          child: const Icon(Icons.directions_car, color: Colors.white),
        ),
        title: Text(title),
        subtitle: Text(date),
        trailing: Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
