part of '../../profile.dart';

class ProfileMenuModel extends ProfileMenuEntity {
  const ProfileMenuModel({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.icon,
    required super.route,
    required super.type,
    super.showChevron = true,
    super.iconColor,
  });

  factory ProfileMenuModel.fromJson(Map<String, dynamic> json) {
    return ProfileMenuModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      icon: _iconFromCodePoint(json['iconCodePoint']),
      route: json['route'] ?? '',
      type: _typeFromIndex(json['typeIndex']),
      showChevron: json['showChevron'] ?? true,
      iconColor: json['iconColor'] != null 
          ? Color(json['iconColor']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'iconCodePoint': icon.codePoint,
      'route': route,
      'typeIndex': type.index,
      'showChevron': showChevron,
      'iconColor': iconColor?.toARGB32(),
    };
  }

  static IconData _iconFromCodePoint(dynamic codePoint) {
    if (codePoint == null) return Icons.help_outline;
    
    try {
      return IconData(
        codePoint is int ? codePoint : int.parse(codePoint.toString()),
        fontFamily: 'MaterialIcons',
      );
    } catch (e) {
      return Icons.help_outline;
    }
  }

  // Helper method untuk convert type index ke ProfileMenuType
  static ProfileMenuType _typeFromIndex(dynamic typeIndex) {
    if (typeIndex == null) return ProfileMenuType.account;
    
    try {
      final index = typeIndex is int ? typeIndex : int.parse(typeIndex.toString());
      if (index >= 0 && index < ProfileMenuType.values.length) {
        return ProfileMenuType.values[index];
      }
    } catch (e) {
      // Handle parsing error
    }
    
    return ProfileMenuType.account;
  }

  // Copy with method untuk immutable updates
  ProfileMenuModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    IconData? icon,
    String? route,
    ProfileMenuType? type,
    bool? showChevron,
    Color? iconColor,
  }) {
    return ProfileMenuModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      icon: icon ?? this.icon,
      route: route ?? this.route,
      type: type ?? this.type,
      showChevron: showChevron ?? this.showChevron,
      iconColor: iconColor ?? this.iconColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is ProfileMenuModel &&
      other.id == id &&
      other.title == title &&
      other.subtitle == subtitle &&
      other.icon == icon &&
      other.route == route &&
      other.type == type &&
      other.showChevron == showChevron &&
      other.iconColor == iconColor;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      title,
      subtitle,
      icon,
      route,
      type,
      showChevron,
      iconColor,
    );
  }

  @override
  String toString() {
    return 'ProfileMenuModel(id: $id, title: $title, subtitle: $subtitle, type: $type, route: $route)';
  }
}