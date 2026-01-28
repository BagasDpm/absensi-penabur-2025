library app;

import 'package:absensi_penabur_2025/core/core.dart';
import 'package:absensi_penabur_2025/features/apps/apps.dart';
import 'package:absensi_penabur_2025/features/auth/auth.dart';
import 'package:absensi_penabur_2025/features/calendar/calendar.dart';
import 'package:absensi_penabur_2025/features/home/home.dart';
import 'package:absensi_penabur_2025/features/main_navigation/main_navigation.dart';
import 'package:absensi_penabur_2025/features/menu/menu.dart';
import 'package:absensi_penabur_2025/features/presensi/presensi.dart';
import 'package:absensi_penabur_2025/features/profile/profile.dart';
import 'package:absensi_penabur_2025/features/splash/splash.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'routes/app_routes.dart';
part 'routes/app_pages.dart';

part 'themes/app_theme.dart';
part 'themes/app_colors.dart';

class AbsensiPenaburApp extends StatelessWidget {
  const AbsensiPenaburApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Absensi Penabur 2025',
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.background),
              fit: BoxFit.cover,
            ),
          ),
          child: child,
        );
      },
    );
  }
}