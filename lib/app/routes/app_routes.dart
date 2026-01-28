part of '../app.dart';

abstract class AppRoutes {
  AppRoutes._();
  
  static const splash = _Paths.splash;
  static const login = _Paths.login;
  static const register = _Paths.register;
  static const mainNavigation = _Paths.mainNavigation;
  static const home = _Paths.home;
  static const apps = _Paths.apps;
  static const presensi = _Paths.presensi;
  static const calendar = _Paths.calendar;
  static const profile = _Paths.profile;
  
  static const payroll = _Paths.payroll;
  static const cuti = _Paths.cuti;
  static const ticketing = _Paths.ticketing;
  static const lembur = _Paths.lembur;


  static const sim = _Paths.sim;
  static const sdm = _Paths.sdm;
  static const biro = _Paths.biro;
  static const pkksb = _Paths.pkksb;
  
  static const eventDetail = _Paths.eventDetail;
  static const newsDetail = _Paths.newsDetail;

  static const attendanceHistory = _Paths.attendanceHistory;

  static const personalInfo = _Paths.personalInfo;
  static const aboutApp = _Paths.aboutApp; 
  static const aboutSas = _Paths.aboutSas;
  static const help = _Paths.help;
}

abstract class _Paths {
  _Paths._();
  
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const mainNavigation = '/main-navigation';
  static const home = '/home';
  static const apps = '/apps';
  static const presensi = '/presensi';
  static const calendar = '/calendar';
  static const profile = '/profile';
  
  static const payroll = '/payroll';
  static const cuti = '/cuti';
  static const ticketing = '/ticketing';
  static const lembur = '/lembur';

  static const sim = '/sim';
  static const sdm = '/sdm';
  static const biro = '/biro';
  static const pkksb = '/pkksb';
  
  static const eventDetail = '/event-detail';
  static const newsDetail = '/news-detail';

  static const attendanceHistory = '/attendance-history';

  static const personalInfo = '/personal-info';
  static const aboutApp = '/about-app'; 
  static const aboutSas = '/about-sas';
  static const help = '/help';

}