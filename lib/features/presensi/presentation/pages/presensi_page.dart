part of '../../presensi.dart';

class PresensiPage extends GetView<PresensiController> {
  const PresensiPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.ensureInitialized();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Presensi'),
        centerTitle: true,
        actions: [
          Obx(() => Padding(
                padding: const EdgeInsets.only(right: 16),
                child: SecurityStatusBadge(
                  isSecure: controller.isSecurityCheckPassed,
                  onTap: () => controller.recheckSecurity(),
                ),
              )),
        ],
      ),
      body: Stack(
        children: [
          Obx(() {
            if (controller.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await controller.refreshTodayAttendance();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildTimeDisplay(context),

                    const SizedBox(height: 20),

                    Obx(() => AttendanceStatusCard(
                          attendance: controller.todayAttendance,
                        )),

                    const SizedBox(height: 20),

                    Obx(() {
                      if (controller.userEmail.isEmpty) {
                        return _buildEmailInput(context);
                      }
                      return const SizedBox.shrink();
                    }),

                    const SizedBox(height: 20),

                    Obx(() => _buildActionButtons(context)),

                    const SizedBox(height: 20),

                    _buildQuickStats(context),

                    const SizedBox(height: 20),

                    _buildHistoryButton(context),
                  ],
                ),
              ),
            );
          }),

          Obx(() => FakeGPSBlockerWidget(
                isFakeGPSDetected: controller.isFakeGPSDetected,
                message: controller.securityMessage,
                onRecheck: () => controller.recheckSecurity(),
              )),
        ],
      ),
    );
  }


  Widget _buildTimeDisplay(BuildContext context) {
    return const TimeDisplayWidget();
  }


  Widget _buildEmailInput(BuildContext context) {
    final emailController = TextEditingController();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Email',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                hintText: 'Masukkan email Anda',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (emailController.text.isNotEmpty) {
                    controller.setUserEmail(emailController.text);
                    controller.refreshTodayAttendance();
                  }
                },
                child: const Text('Simpan Email'),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildTestButtons(BuildContext context) {
    return Obx(() {
      if (!controller.isTestMode) return const SizedBox.shrink();
      
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange),
            ),
            child: Row(
              children: [
                const Icon(Icons.bug_report, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'TEST MODE AKTIF - Untuk Debugging',
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: controller.toggleTestMode,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          
          if (controller.canCheckIn)
            ElevatedButton.icon(
              onPressed: controller.testCheckIn,
              icon: const Icon(Icons.login),
              label: const Text('🧪 TEST CHECK IN'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          
          if (controller.canCheckOut) ...[
            if (controller.canCheckIn) const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: controller.testCheckOut,
              icon: const Icon(Icons.logout),
              label: const Text('🧪 TEST CHECK OUT'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
          
          const SizedBox(height: 16),
        ],
      );
    });
  }


  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        if (controller.canCheckIn)
          _buildActionButton(
            context: context,
            label: 'Scan QR untuk Check In',
            icon: Icons.qr_code_scanner,
            color: Colors.green,
            onPressed: () => _openQRScanner(context),
          ),

        if (controller.canCheckOut) ...[
          if (controller.canCheckIn) const SizedBox(height: 12),
          _buildActionButton(
            context: context,
            label: 'Scan QR untuk Check Out',
            icon: Icons.qr_code_scanner,
            color: Colors.orange,
            onPressed: () => _openQRScanner(context),
          ),
        ],

        const SizedBox(height: 16),
        _buildTestButtons(context),

        if (!controller.canCheckIn && !controller.canCheckOut)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.blue.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: Colors.blue,
                  size: 28,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    controller.hasCheckedOutToday
                        ? 'Anda sudah menyelesaikan absensi hari ini'
                        : 'Belum waktunya check out',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 28),
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
      ),
    );
  }


  Widget _buildQuickStats(BuildContext context) {
    return Obx(() {
      return Row(
        children: [
          Expanded(
            child: _buildStatCard(
              context: context,
              icon: Icons.calendar_today,
              label: 'Status',
              value: controller.hasCheckedInToday ? 'Hadir' : 'Belum',
              color: controller.hasCheckedInToday ? Colors.green : Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              context: context,
              icon: Icons.access_time,
              label: 'Durasi',
              value: controller.workDuration,
              color: Colors.blue,
            ),
          ),
        ],
      );
    });
  }

  Widget _buildStatCard({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildHistoryButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {
        Get.to(
          () => const AttendanceHistoryPage(),
          binding: PresensiBinding(),
        );
      },
      icon: const Icon(Icons.history),
      label: const Text('Lihat Riwayat Absensi'),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }


  void _openQRScanner(BuildContext context) {
    if (!controller.isSecurityCheckPassed) {
      Get.snackbar(
        '⚠️ Security Check Failed',
        controller.securityMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => QRScannerWidget(
        onQRScanned: (qrData) {
          controller.onQRScanned(qrData);
        },
        onClose: () {
          controller.closeQRScanner();
        },
      ),
    );
  }
}