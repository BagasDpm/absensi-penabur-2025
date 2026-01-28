part of '../../home.dart';

class HomeController extends GetxController {
  final HomeRepository repository;

  HomeController({required this.repository});

  final _isLoading = false.obs;
  final _user = Rxn<UserEntity>();
  final _news = <NewsEntity>[].obs;
  final _events = <EventEntity>[].obs;
  final _menuItems = <MenuItemEntity>[].obs;
  final _carouselItems = <CarouselItemEntity>[].obs;
  final _hasNotification = true.obs;

  bool get isLoading => _isLoading.value;
  UserEntity? get user => _user.value;
  List<NewsEntity> get news => _news;
  List<EventEntity> get events => _events;
  List<MenuItemEntity> get menuItems => _menuItems;
  List<CarouselItemEntity> get carouselItems => _carouselItems;
  bool get hasNotification => _hasNotification.value;

  String get greeting {
    if (user?.namaDepan != null) {
      return '${AppUtils.getGreeting()}, ${user!.namaDepan}';
    }
    return AppUtils.getGreeting();
  }

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    try {
      _isLoading.value = true;

      final results = await Future.wait([
        repository.getCurrentUser(),
        repository.getNews(),
        repository.getEvents(),
        repository.getMenuItems(),
        repository.getCarouselItems(),
      ]);

      _user.value = results[0] as UserEntity;
      _news.assignAll(results[1] as List<NewsEntity>);
      _events.assignAll(results[2] as List<EventEntity>);
      _menuItems.assignAll(results[3] as List<MenuItemEntity>);
      _carouselItems.assignAll(results[4] as List<CarouselItemEntity>);

    } catch (e) {
      AppUtils.showError('Gagal memuat data beranda: ${e.toString()}');
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshData() async {
    await loadHomeData();
  }

  void onMenuItemTap(MenuItemEntity menuItem) {
    switch (menuItem.id) {
      case 'payroll':
        Get.toNamed(AppRoutes.payroll);
        break;
      case 'cuti':
        Get.toNamed(AppRoutes.cuti);
        break;
      case 'ticketing':
        Get.toNamed(AppRoutes.ticketing);
        break;
      case 'lembur':
        Get.toNamed(AppRoutes.lembur);
        break;
      default:
        if (menuItem.route.isNotEmpty) {
          Get.toNamed(menuItem.route);
        } else {
          AppUtils.showSnackbar('Info', 'Fitur ${menuItem.title} akan segera hadir');
        }
    }
  }

  void onEventTap(EventEntity event) {
    Get.toNamed(AppRoutes.eventDetail, arguments: event.id);
  }

  void onNewsTap(NewsEntity news) {
    Get.toNamed(AppRoutes.newsDetail, arguments: news.id);
  }

  void onProfileTap() {
    Get.toNamed(AppRoutes.profile);
  }

  void onCarouselTap(CarouselItemEntity item) {
    if (item.actionUrl != null && item.actionUrl!.isNotEmpty) {
      if (item.actionUrl!.startsWith('/')) {
        Get.toNamed(item.actionUrl!);
      } else {
        AppUtils.showSnackbar('Info', 'Membuka ${item.actionUrl}');
      }
    }
  }

  void clearNotification() {
    _hasNotification.value = false;
    AppUtils.showSnackbar('Notifikasi', 'Notifikasi telah dibaca');
  }

  void quickCheckIn() {
    Get.toNamed(AppRoutes.presensi);
    AppUtils.showSnackbar('Presensi', 'Membuka halaman presensi...');
  }

  void quickViewPayroll() {
    Get.toNamed(AppRoutes.payroll);
  }

  void quickRequestCuti() {
    Get.toNamed(AppRoutes.cuti);
  }

  void quickCreateTicket() {
    Get.toNamed(AppRoutes.ticketing);
  }
}