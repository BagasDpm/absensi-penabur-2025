part of '../app.dart';

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
      name: _Paths.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: _Paths.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ), 
    GetPage(
      name: _Paths.mainNavigation,
      page: () => const MainNavigationPage(),
      binding: MainNavigationBinding(),
    ),
    GetPage(
      name: _Paths.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.apps,
      page: () => const AppsPage(),
      binding: AppsBinding(),
    ),
    GetPage(
      name: _Paths.presensi,
      page: () => const PresensiPage(),
      binding: PresensiBinding(),
    ),
    GetPage(
      name: _Paths.attendanceHistory,
      page: () => const AttendanceHistoryPage(),
      binding: PresensiBinding(),
    ),

    GetPage(
      name: _Paths.calendar,
      page: () => const CalendarPage(),
      binding: CalendarBinding(),
    ),
    GetPage(
      name: _Paths.profile,
      page: () => const ProfilePage(),
      binding: ProfileBinding()
    ),

    GetPage(
      name: _Paths.personalInfo,
      page: () => const PersonalInfoPage(),
      binding: ProfileBinding()
    ),
    GetPage(
      name: _Paths.help,
      page: () => const HelpPage(),
      binding: ProfileBinding()
    ),
    GetPage(
      name: _Paths.aboutSas,
      page: () => const AboutSasPage(),
      binding: ProfileBinding()
    ),
    GetPage(
      name: _Paths.aboutApp,
      page: () => const AboutAppPage(),
      binding: ProfileBinding()
    ),
    GetPage(
      name: _Paths.payroll,
      page: () => const PayrollPage(),
      binding: PayrollBinding(),
    ),
    GetPage(
      name: _Paths.cuti,
      page: () => const CutiPage(),
      binding: CutiBinding(),
    ),
    GetPage(
      name: _Paths.ticketing,
      page: () => const TicketingPage(),
      binding: TicketingBinding(),
    ),
    GetPage(
      name: _Paths.lembur,
      page: () => const LemburPage(),
      binding: LemburBinding(),
    ),

    GetPage(
      name: _Paths.sim,
      page: () => const SimPage(),
      binding: SimBinding(),
    ),
    GetPage(
      name: _Paths.sdm,
      page: () => const SdmPage(),
      binding: SdmBinding(),
    ),
    GetPage(
      name: _Paths.biro,
      page: () => const BiroPage(),
      binding: BiroBinding(),
    ),
    GetPage(
      name: _Paths.pkksb,
      page: () => const PkksbPage(),
      binding: PkksbBinding(),
    ),
  ];
}