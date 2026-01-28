part of '../../profile.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.help_center,
                    size: 60,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Butuh Bantuan?',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kami siap membantu Anda menggunakan aplikasi Absensi Penabur dengan optimal.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            _buildQuickActions(context),
            
            const SizedBox(height: 20),
            
            _buildFAQSection(context),
            
            const SizedBox(height: 20),
            
            _buildContactSupport(context),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bantuan Cepat',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _buildActionItem(
            context,
            Icons.book_outlined,
            'Panduan Penggunaan',
            'Pelajari cara menggunakan fitur-fitur aplikasi',
            () => _showUserGuide(context),
          ),
          _buildActionItem(
            context,
            Icons.bug_report_outlined,
            'Laporkan Bug',
            'Laporkan masalah atau bug yang Anda temukan',
            () => _reportBug(context),
          ),
          _buildActionItem(
            context,
            Icons.feedback_outlined,
            'Berikan Feedback',
            'Bagikan saran dan masukan untuk aplikasi',
            () => _giveFeedback(context),
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFAQSection(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Frequently Asked Questions',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _buildFAQItem(
            context,
            'Bagaimana cara melakukan presensi?',
            'Buka tab Presensi, pastikan lokasi GPS aktif, lalu tekan tombol Check In atau Check Out sesuai waktu.',
          ),
          _buildFAQItem(
            context,
            'Kenapa tidak bisa check in?',
            'Pastikan Anda berada di lokasi yang diizinkan dan GPS aktif. Jika masih bermasalah, hubungi admin.',
          ),
          _buildFAQItem(
            context,
            'Bagaimana melihat riwayat presensi?',
            'Masuk ke tab Calendar atau lihat histori di halaman Presensi untuk melihat rekap kehadiran Anda.',
          ),
          _buildFAQItem(
            context,
            'Aplikasi sering crash, apa yang harus dilakukan?',
            'Pastikan aplikasi sudah versi terbaru. Jika masih bermasalah, restart aplikasi atau hubungi support.',
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem(BuildContext context, String question, String answer) {
    final theme = Theme.of(context);
    
    return ExpansionTile(
      title: Text(
        question,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            answer,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactSupport(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.support_agent,
            size: 48,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            'Masih Butuh Bantuan?',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tim SAS siap membantu Anda 24/7',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'Email Support',
                  onPressed: () => _contactEmail(),
                  icon: const Icon(Icons.email, size: 18),
                  backgroundColor: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  text: 'WhatsApp',
                  onPressed: () => _contactWhatsApp(),
                  icon: const Icon(Icons.chat, size: 18),
                  isOutlined: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showUserGuide(BuildContext context) {
    AppUtils.showSnackbar('Info', 'Panduan penggunaan akan segera tersedia');
  }

  void _reportBug(BuildContext context) {
    AppUtils.showSnackbar('Info', 'Formulir laporan bug akan segera tersedia');
  }

  void _giveFeedback(BuildContext context) {
    AppUtils.showSnackbar('Info', 'Formulir feedback akan segera tersedia');
  }

  void _contactEmail() {
    AppUtils.showSnackbar('Info', 'Membuka email: sas@bpkpenaburjakarta.or.id');
  }

  void _contactWhatsApp() {
    AppUtils.showSnackbar('Info', 'Membuka WhatsApp support');
  }
}