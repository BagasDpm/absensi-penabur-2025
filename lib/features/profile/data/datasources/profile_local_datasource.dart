part of '../../profile.dart';

class ProfileLocalDataSource {
  List<ProfileMenuModel> getProfileMenus() {
    return [
      const ProfileMenuModel(
        id: 'personal_info',
        title: 'Personal Info',
        subtitle: 'Lihat informasi pribadi Anda',
        icon: Icons.person_outline,
        route: '/personal-info',
        type: ProfileMenuType.account,
      ),

      const ProfileMenuModel(
        id: 'help',
        title: 'Help',
        subtitle: 'Bantuan dan pertanyaan umum',
        icon: Icons.help_outline,
        route: '/help',
        type: ProfileMenuType.support,
      ),

      const ProfileMenuModel(
        id: 'about_sas',
        title: 'About SAS',
        subtitle: 'Tentang divisi Sistem & Aplikasi',
        icon: Icons.business_outlined,
        route: '/about-sas',
        type: ProfileMenuType.about,
      ),
      const ProfileMenuModel(
        id: 'about_app',
        title: 'About Application',
        subtitle: 'Informasi aplikasi dan versi',
        icon: Icons.info_outline,
        route: '/about-app',
        type: ProfileMenuType.about,
      ),

      const ProfileMenuModel(
        id: 'logout',
        title: 'Logout',
        subtitle: 'Keluar dari aplikasi',
        icon: Icons.logout,
        route: '/logout',
        type: ProfileMenuType.action,
        showChevron: false,
        iconColor: Colors.red,
      ),
    ];
  }

  Future<String> getAppVersion() async {
    return '1.0.0';
  }

  Future<Map<String, String>> getAboutSasInfo() async {
    return {
      'divisionName': 'Sistem & Aplikasi Sekolah (SAS)',
      'description': 'Divisi yang bertanggung jawab untuk pengembangan dan pemeliharaan sistem informasi dan aplikasi digital di lingkungan BPK PENABUR Jakarta.',
      'mission': 'Menyediakan solusi teknologi terdepan untuk mendukung proses pendidikan dan administrasi yang efektif dan efisien.',
      'vision': 'Menjadi divisi teknologi terpercaya yang memberikan inovasi berkelanjutan dalam bidang pendidikan digital.',
      'teamSize': '12 orang',
      'established': '2018',
      'contact': 'sas@bpkpenaburjakarta.or.id',
      'phone': '+62 21 1234 5678',
      'address': 'Jakarta, Indonesia',
    };
  }

  Future<Map<String, dynamic>> getAppInfo() async {
    return {
      'appName': 'Absensi Penabur 2025',
      'version': '1.0.0',
      'buildNumber': '1',
      'description': 'Aplikasi mobile modern untuk sistem presensi karyawan dan siswa BPK PENABUR Jakarta.',
      'developer': 'Tim Sistem & Aplikasi Sekolah',
      'organization': 'BPK PENABUR Jakarta',
      'releaseDate': 'September 2025',
      'platform': 'Android & iOS',
      'framework': 'Flutter 3.24.0',
      'stateManagement': 'GetX',
      'architecture': 'Clean Architecture',
      'minSdk': 'Android 21+ / iOS 12+',
    };
  }

  Future<List<Map<String, dynamic>>> getFAQData() async {
    return [
      {
        'question': 'Bagaimana cara melakukan presensi?',
        'answer': 'Buka tab Presensi, pastikan lokasi GPS aktif, lalu tekan tombol Check In atau Check Out sesuai waktu.',
      },
      {
        'question': 'Kenapa tidak bisa check in?',
        'answer': 'Pastikan Anda berada di lokasi yang diizinkan dan GPS aktif. Jika masih bermasalah, hubungi admin.',
      },
      {
        'question': 'Bagaimana melihat riwayat presensi?',
        'answer': 'Masuk ke tab Calendar atau lihat histori di halaman Presensi untuk melihat rekap kehadiran Anda.',
      },
      {
        'question': 'Aplikasi sering crash, apa yang harus dilakukan?',
        'answer': 'Pastikan aplikasi sudah versi terbaru. Jika masih bermasalah, restart aplikasi atau hubungi support.',
      },
      {
        'question': 'Bagaimana cara mengubah password?',
        'answer': 'Password dikelola oleh sistem Google Workspace BPK PENABUR. Hubungi admin IT untuk reset password.',
      },
      {
        'question': 'Data presensi tidak sinkron, bagaimana solusinya?',
        'answer': 'Pastikan koneksi internet stabil, lalu pull-to-refresh di halaman presensi untuk sinkronisasi data.',
      },
    ];
  }

  Future<void> clearUserData() async {
  }
}