part of '../../apps.dart';

class AppMenuEntity {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String route;
  final bool isAvailable;

  const AppMenuEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.route,
    this.isAvailable = true,
  });
}