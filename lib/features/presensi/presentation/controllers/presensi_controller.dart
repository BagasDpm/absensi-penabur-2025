part of '../../presensi.dart';

class PresensiController extends GetxController {
  final PresensiRepository _repository;
  final SecurityCheckService _securityService;
  
  Timer? _timeUpdateTimer;
  
  PresensiController({
    required PresensiRepository repository,
    required SecurityCheckService securityService,
  })  : _repository = repository,
        _securityService = securityService {
    if (kDebugMode) {
      print('🔵 PresensiController constructor called');
    }
  }

  
  final _isLoading = false.obs;
  final _isInitialized = false.obs;
  final _currentTime = DateTime.now().obs;
  
  final _userEmail = ''.obs;
  final _currentLokasi = ''.obs;
  
  final _todayAttendance = Rxn<AttendanceEntity>();
  final _attendanceHistory = <AttendanceEntity>[].obs;
  final _totalJamKerja = 0.0.obs;
  
  final _canCheckIn = false.obs;
  final _canCheckOut = false.obs;
  
  final _isFakeGPSDetected = false.obs;
  final _isSecurityCheckPassed = true.obs;
  final _securityMessage = ''.obs;
  
  final _isQRScannerActive = false.obs;
  final _scannedQRData = ''.obs;

  final _isTestMode = true.obs;
  final _testLokasi = 'Kantor Pusat (TEST)'.obs;

  
  bool get isLoading => _isLoading.value;
  bool get isInitialized => _isInitialized.value;
  DateTime get currentTime => _currentTime.value;
  
  String get userEmail => _userEmail.value;
  String get currentLokasi => _currentLokasi.value;
  
  AttendanceEntity? get todayAttendance => _todayAttendance.value;
  List<AttendanceEntity> get attendanceHistory => _attendanceHistory;
  double get totalJamKerja => _totalJamKerja.value;
  
  bool get canCheckIn => _canCheckIn.value;
  bool get canCheckOut => _canCheckOut.value;
  
  bool get isFakeGPSDetected => _isFakeGPSDetected.value;
  bool get isSecurityCheckPassed => _isSecurityCheckPassed.value;
  String get securityMessage => _securityMessage.value;
  
  bool get isQRScannerActive => _isQRScannerActive.value;
  String get scannedQRData => _scannedQRData.value;

  bool get isTestMode => _isTestMode.value;
  String get testLokasi => _testLokasi.value;
  
  bool get hasCheckedInToday => 
      todayAttendance != null && todayAttendance!.checkIn.isNotEmpty;
  bool get hasCheckedOutToday => 
      todayAttendance != null && todayAttendance!.hasCheckedOut;
  
  String get checkInTime => todayAttendance?.checkIn ?? '-';
  String get checkOutTime => todayAttendance?.checkOut ?? '-';
  
  String get workDuration => todayAttendance?.formattedWorkDuration ?? '-';


  @override
  void onInit() {
    if (kDebugMode) {
      print('🔵 PresensiController onInit called');
    }
    super.onInit();
    
    _startTimeUpdater();
    _setupSecurityListener();
  }

  @override
  void onClose() {
    if (kDebugMode) {
      print('🔵 PresensiController onClose called');
    }
    _timeUpdateTimer?.cancel();
    _securityService.removeFakeGPSListener(_onFakeGPSStatusChanged);
    super.onClose();
  }


  Future<void> ensureInitialized() async {
    if (_isInitialized.value) {
      if (kDebugMode) {
        print('🟢 Already initialized, skipping');
      }
      return;
    }
    
    if (kDebugMode) {
      print('🔵 First time initialization');
    }
    await _initializePresensi();
    _isInitialized.value = true;
  }

  Future<void> _initializePresensi() async {
    if (kDebugMode) {
      print('🔵 _initializePresensi START');
    }
    
    try {
      _isLoading.value = true;
      
      await _loadUserEmail();
      
      await _performSecurityCheck();
      
      if (_isSecurityCheckPassed.value) {
        await _loadTodayAttendance();
        await _checkAttendancePermissions();
      }
      
      if (kDebugMode) {
        print('🟢 _initializePresensi SUCCESS');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 _initializePresensi ERROR: $e');
      }
      Get.snackbar(
        'Error',
        'Gagal menginisialisasi: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      _isLoading.value = false;
    }
  }


  Future<void> _loadUserEmail() async {
    try {
      _userEmail.value = 'user@example.com';
      
      if (kDebugMode) {
        print('📧 User email loaded: ${_userEmail.value}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Error loading user email: $e');
      }
    }
  }

  void setUserEmail(String email) {
    _userEmail.value = email;
  }

  void setCurrentLokasi(String lokasi) {
    _currentLokasi.value = lokasi;
  }


  void _setupSecurityListener() {
    _securityService.addFakeGPSListener(_onFakeGPSStatusChanged);
  }

  void _onFakeGPSStatusChanged(bool isFake) {
    _isFakeGPSDetected.value = isFake;
    _isSecurityCheckPassed.value = !isFake;
    
    if (isFake) {
      _securityMessage.value = 
          '⚠️ Fake GPS Terdeteksi!\nSilakan uninstall aplikasi fake GPS untuk melanjutkan.';
      
      Get.snackbar(
        '⚠️ Peringatan Keamanan',
        'Fake GPS terdeteksi! Aplikasi tidak dapat digunakan.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 5),
        isDismissible: false,
      );
    } else {
      _securityMessage.value = '';
    }
  }

  Future<void> _performSecurityCheck() async {
    try {
      final isSafe = await _repository.performSecurityCheck();
      _isSecurityCheckPassed.value = isSafe;
      
      if (!isSafe) {
        final isFakeGPS = _securityService.isFakeGPSDetected;
        _isFakeGPSDetected.value = isFakeGPS;
        
        if (isFakeGPS) {
          _securityMessage.value = 
              '⚠️ Fake GPS Terdeteksi!\nSilakan uninstall aplikasi fake GPS untuk melanjutkan.';
        } else {
          _securityMessage.value = 
              '⚠️ Security check gagal.\nDevice tidak memenuhi syarat keamanan.';
        }
      }
      
      if (kDebugMode) {
        print('🔒 Security check: ${isSafe ? "PASSED" : "FAILED"}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Security check error: $e');
      }
      _isSecurityCheckPassed.value = false;
    }
  }

  Future<void> recheckSecurity() async {
    _isLoading.value = true;
    await _performSecurityCheck();
    _isLoading.value = false;
    
    if (_isSecurityCheckPassed.value) {
      Get.snackbar(
        '✅ Security Check',
        'Security check berhasil!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }


  void _startTimeUpdater() {
    _timeUpdateTimer?.cancel();
    
    _timeUpdateTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _currentTime.value = DateTime.now();
      _checkAttendancePermissions();
    });
  }


  Future<void> _loadTodayAttendance() async {
    try {
      if (_userEmail.value.isEmpty) return;
      
      final attendance = await _repository.getTodayAttendance(_userEmail.value);
      _todayAttendance.value = attendance;
      
      if (attendance != null) {
        _currentLokasi.value = attendance.lokasi;
      }
      
      if (kDebugMode) {
        print('📊 Today attendance loaded: $attendance');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Error loading today attendance: $e');
      }
    }
  }

  Future<void> refreshTodayAttendance() async {
    _isLoading.value = true;
    await _loadTodayAttendance();
    await _checkAttendancePermissions();
    _isLoading.value = false;
  }


  Future<void> _checkAttendancePermissions() async {
    try {
      if (_userEmail.value.isEmpty) return;
      
      final canCheckInResult = await _repository.canCheckIn(_userEmail.value);
      _canCheckIn.value = canCheckInResult && _isSecurityCheckPassed.value;
      
      final canCheckOutResult = await _repository.canCheckOut(_userEmail.value);
      _canCheckOut.value = canCheckOutResult && _isSecurityCheckPassed.value;
      
      if (kDebugMode) {
        print('✅ Can check in: ${_canCheckIn.value}');
        print('✅ Can check out: ${_canCheckOut.value}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Error checking permissions: $e');
      }
    }
  }


  void openQRScanner() {
    if (!_isSecurityCheckPassed.value) {
      Get.snackbar(
        '⚠️ Security Check Failed',
        'Tidak dapat membuka QR scanner. ${_securityMessage.value}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    
    _isQRScannerActive.value = true;
    
    if (kDebugMode) {
      print('📷 Opening QR scanner...');
    }
  }

  void closeQRScanner() {
    _isQRScannerActive.value = false;
    _scannedQRData.value = '';
  }

  Future<void> onQRScanned(String qrData) async {
    try {
      _scannedQRData.value = qrData;
      _isQRScannerActive.value = false;
      
      if (kDebugMode) {
        print('📱 QR Scanned: $qrData');
      }
      
      final parsedData = _parseQRData(qrData);
      
      if (parsedData != null) {
        _currentLokasi.value = parsedData['lokasi'] ?? '';
        final qrToken = parsedData['token'];
        
        if (_canCheckIn.value) {
          await performCheckIn(qrToken: qrToken);
        } else if (_canCheckOut.value) {
          await performCheckOut();
        } else {
          Get.snackbar(
            '⚠️ Tidak Dapat Absen',
            'Anda sudah melakukan absensi hari ini atau di luar jam absensi.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      } else {
        Get.snackbar(
          '❌ QR Code Invalid',
          'QR code tidak dapat dibaca. Silakan coba lagi.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 QR scan error: $e');
      }
      Get.snackbar(
        '❌ Error',
        'Gagal memproses QR code: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Map<String, dynamic>? _parseQRData(String qrData) {
    try {
      return json.decode(qrData) as Map<String, dynamic>;
    } catch (e) {
      if (qrData.contains('LOKASI:')) {
        final parts = qrData.split('|');
        String? lokasi;
        String? token;
        
        for (var part in parts) {
          if (part.startsWith('LOKASI:')) {
            lokasi = part.substring(7);
          } else if (part.startsWith('TOKEN:')) {
            token = part.substring(6);
          }
        }
        
        if (lokasi != null) {
          return {'lokasi': lokasi, 'token': token};
        }
      }
      
      return null;
    }
  }


  Future<void> performCheckIn({String? qrToken}) async {
    if (_userEmail.value.isEmpty) {
      Get.snackbar(
        '❌ Error',
        'Email user tidak ditemukan',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    
    if (_currentLokasi.value.isEmpty) {
      Get.snackbar(
        '❌ Error',
        'Lokasi belum dipilih. Scan QR code terlebih dahulu.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    
    if (!_canCheckIn.value) {
      Get.snackbar(
        '⚠️ Tidak Dapat Check In',
        'Anda sudah check in hari ini atau belum waktunya check in.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    
    try {
      _isLoading.value = true;
      
      final result = await _repository.checkIn(
        email: _userEmail.value,
        lokasi: _currentLokasi.value,
        qrToken: qrToken,
      );
      
      _todayAttendance.value = result;
      await _checkAttendancePermissions();
      
      Get.snackbar(
        '✅ Check In Berhasil',
        'Check in berhasil pada ${result.checkIn} di ${result.lokasi}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      
      if (kDebugMode) {
        print('✅ Check in success: $result');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Check in error: $e');
      }
      Get.snackbar(
        '❌ Check In Gagal',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      _isLoading.value = false;
    }
  }


  Future<void> performCheckOut() async {
    if (_userEmail.value.isEmpty) {
      Get.snackbar(
        '❌ Error',
        'Email user tidak ditemukan',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    
    if (_todayAttendance.value == null || _todayAttendance.value!.id == null) {
      Get.snackbar(
        '❌ Error',
        'Data check in tidak ditemukan',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    
    if (!_canCheckOut.value) {
      Get.snackbar(
        '⚠️ Tidak Dapat Check Out',
        'Belum waktunya check out atau Anda sudah check out hari ini.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    
    try {
      _isLoading.value = true;
      
      final result = await _repository.checkOut(
        absensiId: _todayAttendance.value!.id!,
        email: _userEmail.value,
        lokasi: _currentLokasi.value,
      );
      
      _todayAttendance.value = result;
      await _checkAttendancePermissions();
      
      Get.snackbar(
        '✅ Check Out Berhasil',
        'Check out berhasil pada ${result.checkOut}. Durasi kerja: ${result.formattedWorkDuration}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      
      if (kDebugMode) {
        print('✅ Check out success: $result');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Check out error: $e');
      }
      Get.snackbar(
        '❌ Check Out Gagal',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      _isLoading.value = false;
    }
  }


  Future<void> testCheckIn() async {
    if (!_isTestMode.value) {
      Get.snackbar(
        '⚠️ Test Mode Disabled',
        'Test mode tidak aktif',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    _currentLokasi.value = _testLokasi.value;
    
    if (kDebugMode) {
      print('🧪 [TEST] Starting test check in...');
      print('🧪 [TEST] Email: ${_userEmail.value}');
      print('🧪 [TEST] Lokasi: ${_currentLokasi.value}');
    }

    await performCheckIn(qrToken: 'TEST_TOKEN_${DateTime.now().millisecondsSinceEpoch}');
  }

  Future<void> testCheckOut() async {
    if (!_isTestMode.value) {
      Get.snackbar(
        '⚠️ Test Mode Disabled',
        'Test mode tidak aktif',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (kDebugMode) {
      print('🧪 [TEST] Starting test check out...');
      print('🧪 [TEST] Email: ${_userEmail.value}');
    }

    await performCheckOut();
  }

  void toggleTestMode() {
    _isTestMode.value = !_isTestMode.value;
    
    if (kDebugMode) {
      print('🧪 [TEST] Test mode: ${_isTestMode.value ? "ENABLED" : "DISABLED"}');
    }
    
    Get.snackbar(
      _isTestMode.value ? '✅ Test Mode Enabled' : '❌ Test Mode Disabled',
      _isTestMode.value 
          ? 'Sekarang bisa menggunakan test button' 
          : 'Test button dinonaktifkan',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: _isTestMode.value ? Colors.green : Colors.grey,
      colorText: Colors.white,
    );
  }



  Future<void> loadAttendanceHistory({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (_userEmail.value.isEmpty) return;
    
    try {
      _isLoading.value = true;
      
      final history = await _repository.getAttendanceHistory(
        email: _userEmail.value,
        startDate: startDate,
        endDate: endDate,
      );
      
      _attendanceHistory.value = history;
      
      if (kDebugMode) {
        print('📊 Attendance history loaded: ${history.length} records');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Error loading attendance history: $e');
      }
      Get.snackbar(
        '❌ Error',
        'Gagal memuat riwayat absensi: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }


  Future<void> loadTotalJamKerja() async {
    if (_userEmail.value.isEmpty) return;
    
    try {
      final result = await _repository.getTotalJamKerja(_userEmail.value);
      _totalJamKerja.value = (result['total_jam'] as num?)?.toDouble() ?? 0.0;
      
      if (kDebugMode) {
        print('⏱️ Total jam kerja: ${_totalJamKerja.value}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔴 Error loading total jam kerja: $e');
      }
    }
  }
}