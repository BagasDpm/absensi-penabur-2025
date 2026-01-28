part of '../../home.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.namaLengkap,
    required super.namaDepan,
    required super.nik,
    required super.posisi,
    required super.divisi,
    required super.lokasi,
    super.profileImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      namaLengkap: json['nama_lengkap'] ?? '',
      namaDepan: json['nama_depan'] ?? '',
      nik: json['nik'] ?? '',
      posisi: json['posisi'] ?? '',
      divisi: json['divisi'] ?? '',
      lokasi: json['lokasi'] ?? '',
      profileImage: json['profile_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama_lengkap': namaLengkap,
      'nama_depan': namaDepan,
      'nik': nik,
      'posisi': posisi,
      'divisi': divisi,
      'lokasi': lokasi,
      'profile_image': profileImage,
    };
  }
}

class NewsModel extends NewsEntity {
  const NewsModel({
    required super.id,
    required super.title,
    required super.description,
    super.imageUrl,
    required super.publishedAt,
    super.tags,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'],
      publishedAt: DateTime.tryParse(json['published_at'] ?? '') ?? DateTime.now(),
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'published_at': publishedAt.toIso8601String(),
      'tags': tags,
    };
  }
}

class EventModel extends EventEntity {
  const EventModel({
    required super.id,
    required super.title,
    required super.description,
    super.imageUrl,
    required super.eventDate,
    super.tags,
    super.location,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'],
      eventDate: DateTime.tryParse(json['event_date'] ?? '') ?? DateTime.now(),
      tags: List<String>.from(json['tags'] ?? []),
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'event_date': eventDate.toIso8601String(),
      'tags': tags,
      'location': location,
    };
  }
}

class MenuItemModel extends MenuItemEntity {
  const MenuItemModel({
    required super.id,
    required super.title,
    required super.icon,
    required super.color,
    required super.route,
  });

  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      icon: _getIconFromString(json['icon'] ?? ''),
      color: _getColorFromString(json['color'] ?? ''),
      route: json['route'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'icon': icon.toString(),
      'color': color.toString(),
      'route': route,
    };
  }

  static IconData _getIconFromString(String iconString) {
    switch (iconString) {
      case 'payroll':
        return Icons.account_balance_wallet_outlined;
      case 'cuti':
        return Icons.schedule_outlined;
      case 'ticketing':
        return Icons.confirmation_number_outlined;
      case 'lembur':
        return Icons.access_time_outlined;
      default:
        return Icons.apps;
    }
  }

  static Color _getColorFromString(String colorString) {
    switch (colorString) {
      case 'primary':
        return AppColors.primary;
      case 'secondary':
        return AppColors.secondary;
      case 'success':
        return AppColors.success;
      case 'warning':
        return AppColors.warning;
      default:
        return AppColors.primary;
    }
  }
}

class CarouselItemModel extends CarouselItemEntity {
  const CarouselItemModel({
    required super.id,
    required super.title,
    super.description,
    super.imageUrl,
    super.actionUrl,
  });

  factory CarouselItemModel.fromJson(Map<String, dynamic> json) {
    return CarouselItemModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      imageUrl: json['image_url'],
      actionUrl: json['action_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'action_url': actionUrl,
    };
  }
}