part of '../../home.dart';

class UserEntity {
  final String namaLengkap;
  final String namaDepan;
  final String nik;
  final String posisi;
  final String divisi;
  final String lokasi;
  final String? profileImage;

  const UserEntity({
    required this.namaLengkap,
    required this.namaDepan,
    required this.nik,
    required this.posisi,
    required this.divisi,
    required this.lokasi,
    this.profileImage,
  });
}

class NewsEntity {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final DateTime publishedAt;
  final List<String> tags;

  const NewsEntity({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.publishedAt,
    this.tags = const [],
  });
}

class EventEntity {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final DateTime eventDate;
  final List<String> tags;
  final String? location;

  const EventEntity({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.eventDate,
    this.tags = const [],
    this.location,
  });
}

class MenuItemEntity {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final String route;

  const MenuItemEntity({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
  });
}

class CarouselItemEntity {
  final String id;
  final String title;
  final String? description;
  final String? imageUrl;
  final String? actionUrl;

  const CarouselItemEntity({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    this.actionUrl,
  });
}