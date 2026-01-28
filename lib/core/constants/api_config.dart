class ApiConfig {
  static const String baseUrl = 'http://ec2-16-78-163-251.ap-southeast-3.compute.amazonaws.com:8001';

  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  static const String apiVersion = 'v1';

  static const String createAbsensi = '/absensi_mobile/';
  static const String listAbsensi = 'absensi_mobile/';

  static String getAbsensiByEmail(String email) => '/absensi_mobile/$email';
  static String updateAbsensi(int absensiId, String email) => '/absensi_mobile/$absensiId/$email';
  static String deleteAbsensi(int absensiId) => '/absensi_mobile/$absensiId';
  static String getTotalJam(String email) => '/absensi_mobile/total-jam/$email';

  static Map<String, String> get defaultHeaders => {
    'Content-Type': 'application/json', 
    'Accept': 'application/json',
  };

  static Map<String, String> getAuthHeaders(String token) => {
        ...defaultHeaders,
        'Authorization': 'Bearer $token', 
  };

  static String getFullUrl(String endpoint) {
    final cleanEndpoint = endpoint.startsWith('/')
        ? endpoint.substring(1)
        : endpoint;
    
    return '$baseUrl/$cleanEndpoint';
  }

  static String buildUrlWithParams(String endpoint, Map<String, dynamic>? queryParams) {
    final url = getFullUrl(endpoint);
    
    if (queryParams == null || queryParams.isEmpty) {
      return url;
    }

    final params = queryParams.entries
        .where((entry) => entry.value != null)
        .map((entry) => '${entry.key}=${Uri.encodeComponent(entry.value.toString())}')
        .join('&');

    return params.isEmpty ? url : '$url?$params';
  }

  static const int statusOk = 200;
  static const int statusCreated = 201;
  static const int statusBadRequest = 400;
  static const int statusUnauthorized = 401;
  static const int statusForbidden = 403;
  static const int statusNotFound = 404;
  static const int statusUnprocessableEntity = 422;
  static const int statusInternalServerError = 500;


  static const String errorNetwork = 'Tidak dapat terhubung ke server';
  static const String errorTimeout = 'Request timeout, silakan coba lagi';
  static const String errorUnknown = 'Terjadi kesalahan, silakan coba lagi';
  static const String errorValidation = 'Data tidak valid';
  static const String errorNotFound = 'Data tidak ditemukan';
  static const String errorUnauthorized = 'Unauthorized, silakan login kembali';
  static const String errorForbidden = 'Akses ditolak';
  static const String errorServerError = 'Server error, silakan coba lagi nanti';
      
}