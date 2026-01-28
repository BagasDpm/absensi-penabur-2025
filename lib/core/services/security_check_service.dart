import 'package:flutter/foundation.dart';
import 'device_identifier_service.dart';
import 'fake_gps_detector_service.dart';

class SecurityCheckService {
  static final SecurityCheckService _instance = SecurityCheckService._internal();
  factory SecurityCheckService() => _instance;
  SecurityCheckService._internal();

  final _deviceIdentifier = DeviceIdentifierService();
  final _fakeGPSDetector = FakeGPSDetectorService();

  Future<void> initialize() async {
    if (kDebugMode) {
      print('[Security] Initializing security services...');
    }
    
    try {
      await _fakeGPSDetector.initialize();
      
      _fakeGPSDetector.startContinuousCheck();
      
      if (kDebugMode) {
        print('[Security] ✅ Security services initialized');
      }
    } catch (e) {
      if (kDebugMode) {
        print('[Security] ❌ Initialize error: $e');
      }
    }
  }

  Future<Map<String, dynamic>> getSecurityCheckResult() async {
    try {
      final deviceInfo = await _deviceIdentifier.getFormattedDeviceInfo();
      
      final securityCheck = await _fakeGPSDetector.performSecurityCheck();
      
      final isEmulator = await _deviceIdentifier.isEmulator();

      return {
        'device_info': deviceInfo,
        'security_check': securityCheck,
        'is_emulator': isEmulator,
        'is_safe_to_proceed': _isSafeToProceed(securityCheck, isEmulator),
        'timestamp': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      if (kDebugMode) {
        print('[Security] Get security check error: $e');
      }
      return {
        'error': e.toString(),
        'is_safe_to_proceed': false,
        'timestamp': DateTime.now().toIso8601String(),
      };
    }
  }

  bool _isSafeToProceed(Map<String, dynamic> securityCheck, bool isEmulator) {
    if (securityCheck['is_fake_gps_detected'] == true) {
      return false;
    }

    if (isEmulator) {
      return false;
    }


    return true;
  }

  bool get isFakeGPSDetected => _fakeGPSDetector.isFakeGPSDetected;

  bool get isCheckingEnabled => _fakeGPSDetector.isCheckingEnabled;

  void addFakeGPSListener(Function(bool isFake) listener) {
    _fakeGPSDetector.addListener(listener);
  }

  void removeFakeGPSListener(Function(bool isFake) listener) {
    _fakeGPSDetector.removeListener(listener);
  }

  Future<bool> recheckFakeGPS() async {
    return await _fakeGPSDetector.forceRecheck();
  }

  void startMonitoring() {
    _fakeGPSDetector.startContinuousCheck();
  }

  void stopMonitoring() {
    _fakeGPSDetector.stopContinuousCheck();
  }

  Future<String> getDeviceId() async {
    return await _deviceIdentifier.getDeviceId();
  }

  Future<Map<String, dynamic>> getDeviceInfo() async {
    return await _deviceIdentifier.getFormattedDeviceInfo();
  }

  Future<void> dispose() async {
    await _fakeGPSDetector.dispose();
    _deviceIdentifier.clearCache();
  }
}