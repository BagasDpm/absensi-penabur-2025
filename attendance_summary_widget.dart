// part of '../../presensi.dart';

// class AttendanceSummaryWidget extends StatelessWidget {
//   const AttendanceSummaryWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header
//             Row(
//               children: [
//                 Icon(
//                   Icons.analytics_outlined,
//                   color: Theme.of(context).colorScheme.primary,
//                   size: 24,
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   'Ringkasan Bulan Ini',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w700,
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
            
//             // Static summary untuk sekarang (ganti dengan real data nanti)
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildSummaryItem(
//                     'Hadir',
//                     '22',
//                     Colors.green,
//                     Icons.check_circle_outline,
//                     context,
//                   ),
//                 ),
//                 Expanded(
//                   child: _buildSummaryItem(
//                     'Terlambat',
//                     '3',
//                     Colors.orange,
//                     Icons.schedule_outlined,
//                     context,
//                   ),
//                 ),
//                 Expanded(
//                   child: _buildSummaryItem(
//                     'Tidak Hadir',
//                     '1',
//                     Colors.red,
//                     Icons.cancel_outlined,
//                     context,
//                   ),
//                 ),
//               ],
//             ),
            
//             const SizedBox(height: 20),
            
//             // Working Hours Info
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Theme.of(context).colorScheme.primary.withOpacity(0.1),
//                     Theme.of(context).colorScheme.primary.withOpacity(0.05),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     Icons.access_time,
//                     color: Theme.of(context).colorScheme.primary,
//                     size: 20,
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     'Total Jam Kerja',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//                   ),
//                   const Spacer(),
//                   Text(
//                     '176 jam',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Theme.of(context).colorScheme.primary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
            
//             const SizedBox(height: 16),
            
//             // Quick Actions
//             SizedBox(
//               width: double.infinity,
//               child: OutlinedButton.icon(
//                 onPressed: () => Get.to(() => const AttendanceHistoryPage()),
//                 icon: const Icon(Icons.history, size: 18),
//                 label: const Text('Lihat Riwayat Lengkap'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSummaryItem(
//     String label,
//     String value,
//     Color color,
//     IconData icon,
//     BuildContext context,
//   ) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Column(
//         children: [
//           Container(
//             width: 50,
//             height: 50,
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.1),
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: color.withOpacity(0.3),
//                 width: 2,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color: color,
//               size: 24,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: color,
//             ),
//           ),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
//               fontWeight: FontWeight.w500,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }