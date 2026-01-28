part of '../../presensi.dart';

class PresensiRepositoryImpl implements PresensiRepository {
  final PresensiRemoteDataSource _remoteDataSource;
  final SecurityCheckService _securityService;

  PresensiRepositoryImpl({
    required PresensiRemoteDataSource remoteDataSource,
    SecurityCheckService? securityService,
  })  : _remoteDataSource = remoteDataSource,
        _securityService = securityService ?? SecurityCheckService();

  // ========== CHECK IN ==========

  @override
  Future<AttendanceEntity> checkIn({
    required String email,
    required String lokasi,
    String? qrToken,
  }) async {
    try {
      // 1. Perform security check
      final securityCheck = await _securityService.getSecurityCheckResult();
      
      // 2. Block if not safe
      if (securityCheck['is_safe_to_proceed'] != true) {
        throw Exception('Security check failed. Fake GPS atau emulator terdeteksi.');
      }

      // 3. Get device info
      final deviceInfo = await _securityService.getDeviceInfo();
      final deviceId = deviceInfo['device_id'] as String;

      // 4. Get current time in HH:MM:SS format
      final now = DateTime.now();
      final checkInTime = _formatTime(now);

      // 🔍 LOGGING UNTUK DEBUGGING
      if (kDebugMode) {
        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        print('📍 CHECK IN - DATA YANG AKAN DIKIRIM:');
        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        print('👤 Email          : $email');
        print('📍 Lokasi         : $lokasi');
        print('🕐 Check In Time  : $checkInTime');
        print('🔑 Device ID      : $deviceId');
        print('📱 Device Info    : ${json.encode(deviceInfo)}');
        print('🎫 QR Token       : ${qrToken ?? "null"}');
        print('🔒 Security Check : ${securityCheck['is_safe_to_proceed']}');
        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      }

      // 5. Call API
      final model = await _remoteDataSource.createAbsensi(
        email: email,
        lokasi: lokasi,
        checkIn: checkInTime,
        deviceId: deviceId,
        deviceInfo: json.encode(deviceInfo),
        securityCheck: securityCheck['security_check'] as Map<String, dynamic>?,
        qrToken: qrToken,
      );

      // 🔍 LOGGING RESPONSE
      if (kDebugMode) {
        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        print('✅ CHECK IN BERHASIL - RESPONSE:');
        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
        print('🆔 ID             : ${model.id}');
        print('📍 Lokasi         : ${model.lokasi}');
        print('🕐 Check In       : ${model.checkIn}');
        print('📅 Created At     : ${model.createdAt}');
        print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      }

      return model;
    } catch (e) {
      if (kDebugMode) {
        print('❌ CHECK IN ERROR: $e');
      }
      throw Exception('Failed to check in: $e');
    }
  }

  
  // @override
  // Future<AttendanceEntity> checkIn({
  //   required String email,
  //   required String lokasi,
  //   String? qrToken,
  // }) async {
  //   try {
  //     // 1. Perform security check
  //     final securityCheck = await _securityService.getSecurityCheckResult();
      
  //     // 2. Block if not safe
  //     if (securityCheck['is_safe_to_proceed'] != true) {
  //       throw Exception('Security check failed. Fake GPS atau emulator terdeteksi.');
  //     }

  //     // 3. Get device info
  //     final deviceInfo = await _securityService.getDeviceInfo();
  //     final deviceId = deviceInfo['device_id'] as String;

  //     // 4. Get current time in HH:MM:SS format
  //     final now = DateTime.now();
  //     final checkInTime = _formatTime(now);

  //     // 5. Call API
  //     final model = await _remoteDataSource.createAbsensi(
  //       email: email,
  //       lokasi: lokasi,
  //       checkIn: checkInTime,
  //       deviceId: deviceId,
  //       deviceInfo: json.encode(deviceInfo),
  //       securityCheck: securityCheck['security_check'] as Map<String, dynamic>?,
  //       qrToken: qrToken,
  //     );

  //     return model;
  //   } catch (e) {
  //     throw Exception('Failed to check in: $e');
  //   }
  // }

  // ========== CHECK OUT ==========

  @override
  Future<AttendanceEntity> checkOut({
    required int absensiId,
    required String email,
    required String lokasi,
  }) async {
    try {
      // 1. Perform security check
      final securityCheck = await _securityService.getSecurityCheckResult();
      
      // 2. Block if not safe
      if (securityCheck['is_safe_to_proceed'] != true) {
        throw Exception('Security check failed. Fake GPS atau emulator terdeteksi.');
      }

      // 3. Get device info
      final deviceInfo = await _securityService.getDeviceInfo();
      final deviceId = deviceInfo['device_id'] as String;

      // 4. Get current time
      final now = DateTime.now();
      final checkOutTime = _formatTime(now);

      // 5. Call API
      final model = await _remoteDataSource.updateAbsensi(
        absensiId: absensiId,
        email: email,
        lokasi: lokasi,
        checkOut: checkOutTime,
        deviceId: deviceId,
        deviceInfo: json.encode(deviceInfo),
        securityCheck: securityCheck['security_check'] as Map<String, dynamic>?,
      );

      return model;
    } catch (e) {
      throw Exception('Failed to check out: $e');
    }
  }

  // ========== GET ATTENDANCE HISTORY ==========

  @override
  Future<List<AttendanceEntity>> getAttendanceHistory({
    required String email,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      // Get all attendance for email
      final models = await _remoteDataSource.getListAbsensi(email: email);
      
      // Filter by date if provided
      if (startDate != null || endDate != null) {
        return models.where((model) {
          if (model.createdAt == null) return false;
          
          final date = model.createdAt!;
          
          if (startDate != null && date.isBefore(startDate)) {
            return false;
          }
          
          if (endDate != null && date.isAfter(endDate)) {
            return false;
          }
          
          return true;
        }).toList();
      }
      
      return models;
    } catch (e) {
      throw Exception('Failed to get attendance history: $e');
    }
  }

  // ========== GET TODAY'S ATTENDANCE ==========

  @override
  Future<AttendanceEntity?> getTodayAttendance(String email) async {
    try {
      return await _remoteDataSource.getTodayAttendance(email);
    } catch (e) {
      if (kDebugMode) {
        print('[Repository] Get today attendance error: $e');
      }
      return null;
    }
  }

  // ========== DELETE ATTENDANCE ==========

  @override
  Future<bool> deleteAttendance(int absensiId) async {
    try {
      return await _remoteDataSource.deleteAbsensi(absensiId);
    } catch (e) {
      throw Exception('Failed to delete attendance: $e');
    }
  }

  // ========== GET TOTAL JAM KERJA ==========

  @override
  Future<Map<String, dynamic>> getTotalJamKerja(String email) async {
    try {
      return await _remoteDataSource.getTotalJamKerja(email);
    } catch (e) {
      throw Exception('Failed to get total jam kerja: $e');
    }
  }

  // ========== VALIDATION: CAN CHECK IN ==========

  @override
  Future<bool> canCheckIn(String email) async {
    try {
      // 1. Check security first
      final isSafe = await performSecurityCheck();
      if (!isSafe) return false;

      // 2. Check time (can check in from 06:00 AM)
      final now = DateTime.now();
      if (now.hour < 6) {
        return false;
      }

      // 3. Check if already checked in today
      final todayAttendance = await getTodayAttendance(email);
      
      // Can check in if no attendance today
      return todayAttendance == null;
    } catch (e) {
      if (kDebugMode) {
        print('[Repository] Can check in error: $e');
      }
      return false;
    }
  }

  // ========== VALIDATION: CAN CHECK OUT ==========

  @override
  Future<bool> canCheckOut(String email) async {
    try {
      // 1. Check security first
      final isSafe = await performSecurityCheck();
      if (!isSafe) return false;

      // 2. Check if checked in today
      final todayAttendance = await getTodayAttendance(email);
      if (todayAttendance == null) {
        return false; // Must check in first
      }

      // 3. Check if already checked out
      if (todayAttendance.hasCheckedOut) {
        return false; // Already checked out
      }

      // 4. Check time (can check out from 4:00 PM)
      final now = DateTime.now();
      if (now.hour < 16) {
        return false;
      }

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('[Repository] Can check out error: $e');
      }
      return false;
    }
  }

  // ========== SECURITY CHECK ==========

  @override
  Future<bool> performSecurityCheck() async {
    try {
      final result = await _securityService.getSecurityCheckResult();
      return result['is_safe_to_proceed'] == true;
    } catch (e) {
      if (kDebugMode) {
        print('[Repository] Security check error: $e');
      }
      return false;
    }
  }

  @override
  Future<Map<String, dynamic>> getDeviceInfo() async {
    try {
      return await _securityService.getDeviceInfo();
    } catch (e) {
      throw Exception('Failed to get device info: $e');
    }
  }

  // ========== HELPER METHODS ==========

  /// Format time to HH:MM:SS
  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    final second = time.second.toString().padLeft(2, '0');
    return '$hour:$minute:$second';
  }
}