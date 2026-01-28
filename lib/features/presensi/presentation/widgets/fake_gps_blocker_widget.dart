part of '../../presensi.dart';

class FakeGPSBlockerWidget extends StatelessWidget {
  final bool isFakeGPSDetected;
  final String message;
  final VoidCallback? onRecheck;
  
  const FakeGPSBlockerWidget({
    super.key,
    required this.isFakeGPSDetected,
    this.message = '',
    this.onRecheck,
  });

  @override
  Widget build(BuildContext context) {
    if (!isFakeGPSDetected) return const SizedBox.shrink();
    
    return Container(
      color: Colors.black.withValues(alpha: 0.9),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_rounded,
                  color: Colors.red,
                  size: 80,
                ),
              ),
              
              const SizedBox(height: 32),
              
              const Text(
                '⚠️ Fake GPS Terdeteksi',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              Text(
                message.isNotEmpty
                    ? message
                    : 'Aplikasi mendeteksi penggunaan fake GPS atau mock location.\n\n'
                      'Untuk melanjutkan, silakan:\n'
                      '1. Uninstall aplikasi fake GPS\n'
                      '2. Matikan Developer Options\n'
                      '3. Restart aplikasi ini',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 16,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 32),
              
              if (onRecheck != null)
                ElevatedButton.icon(
                  onPressed: onRecheck,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Periksa Ulang'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              
              const SizedBox(height: 16),
              
              Text(
                'Aplikasi akan otomatis tersedia setelah fake GPS dihapus',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecurityStatusBadge extends StatelessWidget {
  final bool isSecure;
  final VoidCallback? onTap;
  
  const SecurityStatusBadge({
    super.key,
    required this.isSecure,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isSecure
              ? Colors.green.withValues(alpha: 0.1)
              : Colors.red.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSecure ? Colors.green : Colors.red,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSecure ? Icons.verified_user : Icons.warning_rounded,
              color: isSecure ? Colors.green : Colors.red,
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(
              isSecure ? 'Aman' : 'Fake GPS',
              style: TextStyle(
                color: isSecure ? Colors.green : Colors.red,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}