part of '../../home.dart';

abstract class HomeRepository {
  Future<UserEntity> getCurrentUser();
  Future<List<NewsEntity>> getNews();
  Future<List<EventEntity>> getEvents();
  Future<List<MenuItemEntity>> getMenuItems();
  Future<List<CarouselItemEntity>> getCarouselItems();
}