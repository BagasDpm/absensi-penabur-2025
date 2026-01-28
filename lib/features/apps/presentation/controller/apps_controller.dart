part of '../../apps.dart';

class AppsController extends GetxController {
  final _isLoading = false.obs;
  final _searchQuery = ''.obs;

  bool get isLoading => _isLoading.value;
  String get searchQuery => _searchQuery.value;

  final List<AppMenuEntity> appMenus = [
    const AppMenuEntity(
      id: 'payroll',
      title: 'Payroll',
      description: 'Kelola informasi gaji dan slip gaji',
      icon: Icons.account_balance_wallet_outlined,
      color: AppColors.primary,
      route: '/payroll',
      isAvailable: true,
    ),
    const AppMenuEntity(
      id: 'cuti',
      title: 'Cuti',
      description: 'Pengajuan dan riwayat cuti',
      icon: Icons.event_available_outlined,
      color: AppColors.success,
      route: '/cuti',
      isAvailable: true,
    ),
    const AppMenuEntity(
      id: 'ticketing',
      title: 'Ticketing',
      description: 'Layanan bantuan dan dukungan',
      icon: Icons.confirmation_number_outlined,
      color: AppColors.secondary,
      route: '/ticketing',
      isAvailable: true,
    ),
    const AppMenuEntity(
      id: 'lembur',
      title: 'Lembur',
      description: 'Pengajuan Lembur dan riwayat lembur',
      icon: Icons.access_time_outlined,
      color: AppColors.warning,
      route: '/lembur',
      isAvailable: true,
    ),
    const AppMenuEntity(
      id: 'sim',
      title: 'SIM',
      description: 'Sistem Informasi Manajemen',
      icon: Icons.business_center_outlined,
      color: Color(0xFF6366F1),
      route: '/sim',
      isAvailable: true,
    ),
    const AppMenuEntity(
      id: 'sdm',
      title: 'SDM',
      description: 'Sistem Data Manajemen',
      icon: Icons.people_outline,
      color: Color(0xFFEC4899),
      route: '/sdm',
      isAvailable: true,
    ),
    const AppMenuEntity(
      id: 'biro',
      title: 'BIRO',
      description: 'Biro Administrasi',
      icon: Icons.folder_outlined,
      color: Color(0xFF8B5CF6),
      route: '/biro',
      isAvailable: true,
    ),
    const AppMenuEntity(
      id: 'pkksb',
      title: 'PKKSB',
      description: 'Pusat Keuangan dan Kesiswaan',
      icon: Icons.school_outlined,
      color: Color(0xFF14B8A6),
      route: '/pkksb',
      isAvailable: true,
    ),
  ];

  List<AppMenuEntity> get filteredAppMenus {
    if (_searchQuery.value.isEmpty) {
      return appMenus;
    }
    return appMenus.where((app) {
      return app.title.toLowerCase().contains(_searchQuery.value.toLowerCase()) ||
          app.description.toLowerCase().contains(_searchQuery.value.toLowerCase());
    }).toList();
  }

  void onSearchChanged(String query) {
    _searchQuery.value = query;
  }

  void clearSearch() {
    _searchQuery.value = '';
  }

  void onAppMenuTap(AppMenuEntity menu) {
    if (menu.isAvailable) {
      Get.toNamed(menu.route);
    } else {
      AppUtils.showSnackbar(
        'Info',
        'Fitur ${menu.title} akan segera tersedia',
      );
    }
  }

  AppMenuEntity? getMenuById(String id) {
    try {
      return appMenus.firstWhere((menu) => menu.id == id);
    } catch (e) {
      return null;
    }
  }

  List<AppMenuEntity> getAvailableMenus() {
    return appMenus.where((menu) => menu.isAvailable).toList();
  }

  List<AppMenuEntity> getUnavailableMenus() {
    return appMenus.where((menu) => !menu.isAvailable).toList();
  }
}