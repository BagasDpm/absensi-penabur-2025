part of '../../home.dart';

abstract class HomeRemoteDataSource {
  Future<UserModel> getCurrentUser();
  Future<List<NewsModel>> getNews();
  Future<List<EventModel>> getEvents();
  Future<List<MenuItemModel>> getMenuItems();
  Future<List<CarouselItemModel>> getCarouselItems();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  
  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final User? firebaseUser = _firebaseAuth.currentUser;
      
      if (firebaseUser == null) {
        return const UserModel(
          namaLengkap: 'Guest User',
          namaDepan: 'Guest',
          nik: '0000000000',
          posisi: 'Employee',
          divisi: 'General',
          lokasi: 'Jakarta',
          profileImage: null,
        );
      }

      final String displayName = firebaseUser.displayName ?? 'User';
      
      final List<String> nameParts = displayName.split(' ');
      final String namaDepan = nameParts.isNotEmpty ? nameParts[0] : displayName;
      
      final String email = firebaseUser.email ?? '';
      
      final String nik = email.split('@')[0].replaceAll('.', '').toUpperCase();

      if (kDebugMode) {
        print('🏠 Home: Loading user from Firebase Auth');
        print('📧 Email: $email');
        print('👤 Name: $displayName');
        print('🆔 NIK: $nik');
      }

      return UserModel(
        namaLengkap: displayName,
        namaDepan: namaDepan,
        nik: nik,
        posisi: 'Employee',
        divisi: 'General',  
        lokasi: 'Jakarta',  
        profileImage: firebaseUser.photoURL,
      );
      
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error getting current user: ${e.toString()}');
      }
      
      return const UserModel(
        namaLengkap: 'User',
        namaDepan: 'User',
        nik: '0000000000',
        posisi: 'Employee',
        divisi: 'General',
        lokasi: 'Jakarta',
        profileImage: null,
      );
    }
  }

  @override
  Future<List<NewsModel>> getNews() async {
    await Future.delayed(const Duration(milliseconds: 300));

    return [
      NewsModel(
        id: '1',
        title: 'Berita Terbaru Penabur',
        description: 'Informasi terkini seputar kegiatan dan pengumuman penting untuk seluruh karyawan.',
        publishedAt: DateTime.now().subtract(const Duration(days: 1)),
        tags: ['pengumuman', 'info'],
      ),
      NewsModel(
        id: '2',
        title: 'Update Kebijakan Kerja',
        description: 'Perubahan terbaru dalam kebijakan kerja dan benefit karyawan.',
        publishedAt: DateTime.now().subtract(const Duration(days: 3)),
        tags: ['kebijakan', 'hr'],
      ),
    ];
  }

  @override
  Future<List<EventModel>> getEvents() async {
    await Future.delayed(const Duration(milliseconds: 300));

    return [
      EventModel(
        id: '1',
        title: 'Company Gathering 2025',
        description: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
        eventDate: DateTime.now().add(const Duration(days: 30)),
        tags: ['EVENT 1', 'Event', '1 May'],
        location: 'Jakarta Convention Center',
      ),
      EventModel(
        id: '2',
        title: 'Training Workshop',
        description: 'Pelatihan pengembangan skill untuk semua karyawan.',
        eventDate: DateTime.now().add(const Duration(days: 15)),
        tags: ['Training', 'Skill Development'],
        location: 'Kantor Pusat',
      ),
    ];
  }

  @override
  Future<List<MenuItemModel>> getMenuItems() async {
    await Future.delayed(const Duration(milliseconds: 200));

    return const [
      MenuItemModel(
        id: 'payroll',
        title: 'Payroll',
        icon: Icons.account_balance_wallet_outlined,
        color: AppColors.primary,
        route: '/payroll',
      ),
      MenuItemModel(
        id: 'cuti',
        title: 'Cuti',
        icon: Icons.schedule_outlined,
        color: AppColors.success,
        route: '/cuti',
      ),
      MenuItemModel(
        id: 'ticketing',
        title: 'Ticketing',
        icon: Icons.confirmation_number_outlined,
        color: AppColors.secondary,
        route: '/ticketing',
      ),
      MenuItemModel(
        id: 'lembur',
        title: 'Lembur',
        icon: Icons.access_time_outlined,
        color: AppColors.warning,
        route: '/lembur',
      ),
    ];
  }

  @override
  Future<List<CarouselItemModel>> getCarouselItems() async {
    await Future.delayed(const Duration(milliseconds: 200));

    return const [
      CarouselItemModel(
        id: '1',
        title: 'Selamat datang di Penabur Employee App',
        description: 'Kelola semua kebutuhan kepegawaian dengan mudah',
      ),
      CarouselItemModel(
        id: '2',
        title: 'Kelola absensi dan cuti dengan mudah',
        description: 'Sistem terintegrasi untuk produktivitas maksimal',
      ),
      CarouselItemModel(
        id: '3',
        title: 'Akses payroll dan informasi karyawan',
        description: 'Informasi lengkap dalam genggaman Anda',
      ),
    ];
  }
}