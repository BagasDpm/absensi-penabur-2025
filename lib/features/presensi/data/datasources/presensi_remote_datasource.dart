part of '../../presensi.dart';

class PresensiRemoteDataSource {
  final http.Client _client;

  PresensiRemoteDataSource({http.Client? client})
      : _client = client ?? http.Client();

  // ========== CREATE ABSENSI (CHECK IN) ==========
  
  /// POST /absensi_mobile/
  /// Create new absensi (check in)
  Future<AttendanceModel> createAbsensi({
    required String email,
    required String lokasi,
    required String checkIn,
    String? deviceId,
    String? deviceInfo,
    Map<String, dynamic>? securityCheck,
    String? qrToken,
  }) async {
    try {
      final url = ApiConfig.getFullUrl(ApiConfig.createAbsensi);
      
      final body = {
        'email': email,
        'lokasi': lokasi,
        'check_in': checkIn,
        if (deviceId != null) 'device_id': deviceId,
        if (deviceInfo != null) 'device_info': deviceInfo,
        if (securityCheck != null) 'security_check': securityCheck,
        if (qrToken != null) 'qr_token': qrToken,
      };

      if (kDebugMode) {
        print('[Datasource] POST $url');
        print('[Datasource] Body: $body');
      }

      final response = await _client
          .post(
            Uri.parse(url),
            headers: ApiConfig.defaultHeaders,
            body: json.encode(body),
          )
          .timeout(ApiConfig.connectionTimeout);

      if (kDebugMode) {
        print('[Datasource] Response status: ${response.statusCode}');
        print('[Datasource] Response body: ${response.body}');
      }

      if (response.statusCode == ApiConfig.statusOk ||
          response.statusCode == ApiConfig.statusCreated) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return AttendanceModel.fromJson(jsonData);
      } else if (response.statusCode == ApiConfig.statusUnprocessableEntity) {
        throw Exception(ApiConfig.errorValidation);
      } else if (response.statusCode == ApiConfig.statusInternalServerError) {
        throw Exception(ApiConfig.errorServerError);
      } else {
        throw Exception('Failed to create absensi: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(ApiConfig.errorTimeout);
    } on SocketException {
      throw Exception(ApiConfig.errorNetwork);
    } catch (e) {
      if (kDebugMode) {
        print('[Datasource] Error: $e');
      }
      throw Exception('Failed to create absensi: $e');
    }
  }

  // ========== GET LIST ABSENSI ==========
  
  /// GET /absensi_mobile/
  /// Get list of absensi with optional filters
  Future<List<AttendanceModel>> getListAbsensi({
    String? email,
    String? lokasi,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (email != null) queryParams['email'] = email;
      if (lokasi != null) queryParams['lokasi'] = lokasi;

      final url = ApiConfig.buildUrlWithParams(
        ApiConfig.listAbsensi,
        queryParams,
      );

      if (kDebugMode) {
        print('[Datasource] GET $url');
      }

      final response = await _client
          .get(
            Uri.parse(url),
            headers: ApiConfig.defaultHeaders,
          )
          .timeout(ApiConfig.connectionTimeout);

      if (kDebugMode) {
        print('[Datasource] Response status: ${response.statusCode}');
      }

      if (response.statusCode == ApiConfig.statusOk) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList
            .map((item) => AttendanceModel.fromJson(item as Map<String, dynamic>))
            .toList();
      } else if (response.statusCode == ApiConfig.statusNotFound) {
        return []; // Empty list if not found
      } else {
        throw Exception('Failed to get list absensi: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(ApiConfig.errorTimeout);
    } on SocketException {
      throw Exception(ApiConfig.errorNetwork);
    } catch (e) {
      if (kDebugMode) {
        print('[Datasource] Error: $e');
      }
      throw Exception('Failed to get list absensi: $e');
    }
  }

  // ========== GET ABSENSI BY EMAIL ==========
  
  /// GET /absensi_mobile/{email}
  /// Get absensi by email (returns latest/today's attendance)
  Future<AttendanceModel?> getAbsensiByEmail(String email) async {
    try {
      final url = ApiConfig.getFullUrl(ApiConfig.getAbsensiByEmail(email));

      if (kDebugMode) {
        print('[Datasource] GET $url');
      }

      final response = await _client
          .get(
            Uri.parse(url),
            headers: ApiConfig.defaultHeaders,
          )
          .timeout(ApiConfig.connectionTimeout);

      if (kDebugMode) {
        print('[Datasource] Response status: ${response.statusCode}');
      }

      if (response.statusCode == ApiConfig.statusOk) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return AttendanceModel.fromJson(jsonData);
      } else if (response.statusCode == ApiConfig.statusNotFound) {
        return null; // No attendance found
      } else {
        throw Exception('Failed to get absensi: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(ApiConfig.errorTimeout);
    } on SocketException {
      throw Exception(ApiConfig.errorNetwork);
    } catch (e) {
      if (kDebugMode) {
        print('[Datasource] Error: $e');
      }
      throw Exception('Failed to get absensi by email: $e');
    }
  }

  // ========== UPDATE ABSENSI (CHECK OUT) ==========
  
  /// PUT /absensi_mobile/{absensi_id}/{email}
  /// Update absensi (check out)
  Future<AttendanceModel> updateAbsensi({
    required int absensiId,
    required String email,
    required String lokasi,
    required String checkOut,
    String? deviceId,
    String? deviceInfo,
    Map<String, dynamic>? securityCheck,
  }) async {
    try {
      final url = ApiConfig.getFullUrl(
        ApiConfig.updateAbsensi(absensiId, email),
      );

      final body = {
        'lokasi': lokasi,
        'check_out': checkOut,
        if (deviceId != null) 'device_id': deviceId,
        if (deviceInfo != null) 'device_info': deviceInfo,
        if (securityCheck != null) 'security_check': securityCheck,
      };

      if (kDebugMode) {
        print('[Datasource] PUT $url');
        print('[Datasource] Body: $body');
      }

      final response = await _client
          .put(
            Uri.parse(url),
            headers: ApiConfig.defaultHeaders,
            body: json.encode(body),
          )
          .timeout(ApiConfig.connectionTimeout);

      if (kDebugMode) {
        print('[Datasource] Response status: ${response.statusCode}');
        print('[Datasource] Response body: ${response.body}');
      }

      if (response.statusCode == ApiConfig.statusOk) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return AttendanceModel.fromJson(jsonData);
      } else if (response.statusCode == ApiConfig.statusNotFound) {
        throw Exception(ApiConfig.errorNotFound);
      } else if (response.statusCode == ApiConfig.statusUnprocessableEntity) {
        throw Exception(ApiConfig.errorValidation);
      } else {
        throw Exception('Failed to update absensi: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(ApiConfig.errorTimeout);
    } on SocketException {
      throw Exception(ApiConfig.errorNetwork);
    } catch (e) {
      if (kDebugMode) {
        print('[Datasource] Error: $e');
      }
      throw Exception('Failed to update absensi: $e');
    }
  }

  // ========== DELETE ABSENSI ==========
  
  /// DELETE /absensi_mobile/{absensi_id}
  /// Delete absensi (admin function)
  Future<bool> deleteAbsensi(int absensiId) async {
    try {
      final url = ApiConfig.getFullUrl(ApiConfig.deleteAbsensi(absensiId));

      if (kDebugMode) {
        print('[Datasource] DELETE $url');
      }

      final response = await _client
          .delete(
            Uri.parse(url),
            headers: ApiConfig.defaultHeaders,
          )
          .timeout(ApiConfig.connectionTimeout);

      if (kDebugMode) {
        print('[Datasource] Response status: ${response.statusCode}');
      }

      if (response.statusCode == ApiConfig.statusOk) {
        return true;
      } else if (response.statusCode == ApiConfig.statusNotFound) {
        throw Exception(ApiConfig.errorNotFound);
      } else {
        throw Exception('Failed to delete absensi: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(ApiConfig.errorTimeout);
    } on SocketException {
      throw Exception(ApiConfig.errorNetwork);
    } catch (e) {
      if (kDebugMode) {
        print('[Datasource] Error: $e');
      }
      throw Exception('Failed to delete absensi: $e');
    }
  }

  // ========== GET TOTAL JAM KERJA ==========
  
  /// GET /absensi_mobile/total-jam/{email}
  /// Get total jam kerja for user
  Future<Map<String, dynamic>> getTotalJamKerja(String email) async {
    try {
      final url = ApiConfig.getFullUrl(ApiConfig.getTotalJam(email));

      if (kDebugMode) {
        print('[Datasource] GET $url');
      }

      final response = await _client
          .get(
            Uri.parse(url),
            headers: ApiConfig.defaultHeaders,
          )
          .timeout(ApiConfig.connectionTimeout);

      if (kDebugMode) {
        print('[Datasource] Response status: ${response.statusCode}');
      }

      if (response.statusCode == ApiConfig.statusOk) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else if (response.statusCode == ApiConfig.statusNotFound) {
        return {'total_jam': 0, 'email': email};
      } else {
        throw Exception('Failed to get total jam: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(ApiConfig.errorTimeout);
    } on SocketException {
      throw Exception(ApiConfig.errorNetwork);
    } catch (e) {
      if (kDebugMode) {
        print('[Datasource] Error: $e');
      }
      throw Exception('Failed to get total jam kerja: $e');
    }
  }

  // ========== HELPER: GET TODAY'S ATTENDANCE ==========
  
  /// Get today's attendance for email
  /// Helper method untuk check status hari ini
  Future<AttendanceModel?> getTodayAttendance(String email) async {
    try {
      // Get by email will return latest/today's attendance from backend
      return await getAbsensiByEmail(email);
    } catch (e) {
      if (kDebugMode) {
        print('[Datasource] Get today attendance error: $e');
      }
      return null;
    }
  }

  // ========== CLEANUP ==========
  
  void dispose() {
    _client.close();
  }
}