// import 'package:flutter/material.dart';

// class WalletScreen extends StatelessWidget {
//   const WalletScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Wallet Balance
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: Colors.blue[600],
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.blue.withOpacity(0.4),
//                   blurRadius: 10,
//                   offset: const Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Wallet Balance",
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.black87,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 5),
//                 Text(
//                   "250.00 ETB",
//                   style: TextStyle(
//                     fontSize: 32,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black.withOpacity(0.9),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 30),

//           // Recent Transactions
//           const Text(
//             "Recent Transactions",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 15),

//           Expanded(
//             child: ListView(
//               children: const [
//                 _TransactionTile(
//                   title: "Ride Payment",
//                   subtitle: "Completed • Sep 15, 2025",
//                   amount: "+\25.00 ETB",
//                   isCredit: true,
//                 ),
//                 _TransactionTile(
//                   title: "Withdrawal",
//                   subtitle: "Pending • Sep 12, 2025",
//                   amount: "-\100.00 ETB",
//                   isCredit: false,
//                 ),
//                 _TransactionTile(
//                   title: "Ride Payment",
//                   subtitle: "Completed • Sep 10, 2025",
//                   amount: "+\30.00 ETB",
//                   isCredit: true,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _TransactionTile extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String amount;
//   final bool isCredit;

//   const _TransactionTile({
//     required this.title,
//     required this.subtitle,
//     required this.amount,
//     required this.isCredit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 2,
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: isCredit ? Colors.green[100] : Colors.red[100],
//           child: Icon(
//             isCredit ? Icons.arrow_downward : Icons.arrow_upward,
//             color: isCredit ? Colors.green[800] : Colors.red[800],
//           ),
//         ),
//         title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
//         subtitle: Text(subtitle),
//         trailing: Text(
//           amount,
//           style: TextStyle(
//             color: isCredit ? Colors.green[700] : Colors.red[700],
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  final List<Map<String, dynamic>> transactions = const [
    {
      "title": "Ride Payment",
      "subtitle": "Completed • Sep 15, 2025",
      "amount": "+25.00 ETB",
      "isCredit": true,
    },
    {
      "title": "Withdrawal",
      "subtitle": "Pending • Sep 12, 2025",
      "amount": "-100.00 ETB",
      "isCredit": false,
    },
    {
      "title": "Ride Payment",
      "subtitle": "Completed • Sep 10, 2025",
      "amount": "+30.00 ETB",
      "isCredit": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Wallet Balance
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.blue[600],
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Wallet Balance",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "250.00 ETB",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Recent Transactions
          const Text(
            "Recent Transactions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),

          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final tx = transactions[index];
                final isCredit = tx['isCredit'] as bool;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: isCredit
                            ? Colors.green[100]
                            : Colors.red[100],
                        child: Icon(
                          isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                          color: isCredit ? Colors.green[800] : Colors.red[800],
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Title, Subtitle, Amount Column
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tx['title'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              tx['subtitle'],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              tx['amount'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isCredit
                                    ? Colors.green[700]
                                    : Colors.red[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
