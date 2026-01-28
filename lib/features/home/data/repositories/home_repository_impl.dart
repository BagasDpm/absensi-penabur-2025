part of '../../home.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserEntity> getCurrentUser() async {
    try {
      final userModel = await remoteDataSource.getCurrentUser();
      return userModel;
    } catch (e) {
      throw Exception('Failed to get current user: $e');
    }
  }

  @override
  Future<List<NewsEntity>> getNews() async {
    try {
      final newsModels = await remoteDataSource.getNews();
      return newsModels;
    } catch (e) {
      throw Exception('Failed to get news: $e');
    }
  }

  @override
  Future<List<EventEntity>> getEvents() async {
    try {
      final eventModels = await remoteDataSource.getEvents();
      return eventModels;
    } catch (e) {
      throw Exception('Failed to get events: $e');
    }
  }

  @override
  Future<List<MenuItemEntity>> getMenuItems() async {
    try {
      final menuItemModels = await remoteDataSource.getMenuItems();
      return menuItemModels;
    } catch (e) {
      throw Exception('Failed to get menu items: $e');
    }
  }

  @override
  Future<List<CarouselItemEntity>> getCarouselItems() async {
    try {
      final carouselItemModels = await remoteDataSource.getCarouselItems();
      return carouselItemModels;
    } catch (e) {
      throw Exception('Failed to get carousel items: $e');
    }
  }
}