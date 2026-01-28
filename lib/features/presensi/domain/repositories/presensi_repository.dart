part of '../../presensi.dart';

abstract class PresensiRepository {
  
  Future<AttendanceEntity> checkIn({
    required String email,
    required String lokasi,
    String? qrToken,
  });

  Future<AttendanceEntity> checkOut({
    required int absensiId,
    required String email,
    required String lokasi,
  });

  Future<List<AttendanceEntity>> getAttendanceHistory({
    required String email,
    DateTime? startDate,
    DateTime? endDate,
  });

  Future<AttendanceEntity?> getTodayAttendance(String email);

  Future<bool> deleteAttendance(int absensiId);

  Future<Map<String, dynamic>> getTotalJamKerja(String email);

  
  Future<bool> canCheckIn(String email);

  Future<bool> canCheckOut(String email);

  
  Future<bool> performSecurityCheck();

  Future<Map<String, dynamic>> getDeviceInfo();
}