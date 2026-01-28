part of '../core.dart';

class AppConstants {
  static const String appName = 'Absensi Penabur 2025';
  static const String appVersion = '1.0.0';
  
  static const String baseUrl = '';
  static const String apiVersion = 'v1';
  
  static const String isFirstTimeKey = 'isFirstTime';
  static const String userTokenKey = 'userToken';
  static const String userDataKey = 'userData';
  static const String themeKey = 'theme';
  
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 3);
  
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultRadius = 12.0;
  
  static const List<String> bottomNavTitles = [
    'Home',
    'Apps',
    'Presensi',
    'Calendar',
    'Profile',
  ];
}