part of '../../presensi.dart';

class AttendanceStatusCard extends StatelessWidget {
  final AttendanceEntity? attendance;
  
  const AttendanceStatusCard({
    super.key,
    this.attendance,
  });

  @override
  Widget build(BuildContext context) {
    final hasAttendance = attendance != null;
    final hasCheckedIn = hasAttendance && attendance!.checkIn.isNotEmpty;
    final hasCheckedOut = hasAttendance && attendance!.hasCheckedOut;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  color: Theme.of(context).primaryColor,
                  size: 24,
                ),
                const SizedBox(width: 12),
                const Text(
                  'Status Absensi Hari Ini',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            _buildTimeRow(
              context: context,
              icon: Icons.login_rounded,
              label: 'Check In',
              time: hasCheckedIn ? attendance!.checkIn : '-',
              isCompleted: hasCheckedIn,
              isLate: hasCheckedIn ? attendance!.isLate : false,
            ),
            
            const SizedBox(height: 16),
            
            _buildTimeRow(
              context: context,
              icon: Icons.logout_rounded,
              label: 'Check Out',
              time: hasCheckedOut ? attendance!.checkOut! : '-',
              isCompleted: hasCheckedOut,
            ),
            
            if (hasCheckedOut) ...[
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.timer_rounded,
                        color: Colors.grey[600],
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Durasi Kerja',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  Text(
                    attendance!.formattedWorkDuration,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ],
            
            if (hasAttendance) ...[
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: Colors.grey[600],
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      attendance!.lokasi,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ],
            
            if (!hasAttendance) ...[
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    children: [
                      Icon(
                        Icons.event_available,
                        size: 48,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Belum ada absensi hari ini',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTimeRow({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String time,
    required bool isCompleted,
    bool isLate = false,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isCompleted
                ? (isLate ? Colors.orange : Colors.green).withValues(alpha: 0.1)
                : Colors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: isCompleted
                ? (isLate ? Colors.orange : Colors.green)
                : Colors.grey,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isCompleted
                          ? (isLate ? Colors.orange : Colors.green)
                          : Colors.grey,
                    ),
                  ),
                  if (isLate && isCompleted) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Terlambat',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        Icon(
          isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isCompleted
              ? (isLate ? Colors.orange : Colors.green)
              : Colors.grey,
          size: 20,
        ),
      ],
    );
  }
}