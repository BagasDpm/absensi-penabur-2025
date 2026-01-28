part of '../../profile.dart';

class ProfileMenuEntity {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final ProfileMenuType type;
  final bool showChevron;
  final Color? iconColor;

  const ProfileMenuEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.type,
    this.showChevron = true,
    this.iconColor,
  });
}

enum ProfileMenuType {
  account,
  support,
  about,
  action,
}