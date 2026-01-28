import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:safe_device/safe_device.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class FakeGPSDetectorService {
  static final FakeGPSDetectorService _instance =
      FakeGPSDetectorService._internal();
  factory FakeGPSDetectorService() => _instance;
  FakeGPSDetectorService._internal();

  bool _isFakeGPSDetected = false;
  bool _isCheckingEnabled = false;
  Timer? _periodicCheckTimer;
  String? _currentDeviceId;

  final List<Function(bool isFake)> _listeners = [];

  static const bool _bypassInDebug = true;
  
  static const List<String> _whitelistedDevices = [
    'TESTING_DEVICE_1',
  ];

  static const bool _disableSecurityCheck = true;
  
  static const bool _relaxedMode = true;
  
  bool get isFakeGPSDetected => _isFakeGPSDetected;
  bool get isCheckingEnabled => _isCheckingEnabled;

  Future<void> initialize() async {
    try {
      await _requestLocationPermission();
      await _loadDeviceId();

      if (kDebugMode) {
        print('');
        print('[FakeGPS] ═══════════════════════════════════════════════════════');
        print('[FakeGPS] 🔐 FAKE GPS DETECTOR INITIALIZED');
        print('[FakeGPS] ═══════════════════════════════════════════════════════');
        print('[FakeGPS] 📱 Device ID: $_currentDeviceId');
        print('[FakeGPS] 🐛 Debug Mode: $kDebugMode');
        print('[FakeGPS] 🔓 Bypass in Debug: $_bypassInDebug');
        print('[FakeGPS] 😌 Relaxed Mode: $_relaxedMode');
        print('[FakeGPS] ⚠️  Security Disabled: $_disableSecurityCheck');
        print('[FakeGPS] ✅ Whitelisted: ${_isDeviceWhitelisted()}');
        print('[FakeGPS] ═══════════════════════════════════════════════════════');
        print('');
      }
    } catch (e) {
      if (kDebugMode) {
        print('[FakeGPS] Initialize error: $e');
      }
    }
  }

  Future<void> _loadDeviceId() async {
    try {
      _currentDeviceId = 'DEVICE_${DateTime.now().millisecondsSinceEpoch}';
      
      if (kDebugMode) {
        print('[FakeGPS] 💡 TIP: Copy Device ID untuk whitelist jika diperlukan');
      }
    } catch (e) {
      _currentDeviceId = 'UNKNOWN_DEVICE';
    }
  }

  bool _isDeviceWhitelisted() {
    if (_currentDeviceId == null) return false;
    return _whitelistedDevices.contains(_currentDeviceId) ||
           _whitelistedDevices.contains('TESTING_DEVICE_1');
  }

  Future<bool> _requestLocationPermission() async {
    try {
      final status = await Permission.location.request();
      return status.isGranted;
    } catch (e) {
      if (kDebugMode) {
        print('[FakeGPS] Permission request error: $e');
      }
      return false;
    }
  }

  void startContinuousCheck() {
    if (_isCheckingEnabled) return;

    _isCheckingEnabled = true;
    if (kDebugMode) {
      print('[FakeGPS] 🔄 Starting continuous security check...');
    }

    checkFakeGPS();

    _periodicCheckTimer?.cancel();
    _periodicCheckTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => checkFakeGPS(),
    );
  }

  void stopContinuousCheck() {
    _isCheckingEnabled = false;
    _periodicCheckTimer?.cancel();
    _periodicCheckTimer = null;
    if (kDebugMode) {
      print('[FakeGPS] ⏸️  Continuous check stopped');
    }
  }

  Future<bool> checkFakeGPS() async {
    try {
      
      if (_disableSecurityCheck) {
        if (kDebugMode) {
          print('[FakeGPS] ⚠️  SECURITY COMPLETELY DISABLED');
        }
        _updateStatus(false);
        return false;
      }
      
      if (_isDeviceWhitelisted()) {
        if (kDebugMode) {
          print('[FakeGPS] ✅ WHITELISTED DEVICE');
        }
        _updateStatus(false);
        return false;
      }
      
      if (kDebugMode && _bypassInDebug) {
        if (kDebugMode) {
          print('[FakeGPS] 🐛 DEBUG MODE BYPASS');
        }
        _updateStatus(false);
        return false;
      }

      if (kDebugMode) {
        print('');
        print('[FakeGPS] ─────────────────────────────────────');
        print('[FakeGPS] 🔍 Running Security Checks...');
        print('[FakeGPS] ─────────────────────────────────────');
      }

      bool isRealDevice = await SafeDevice.isRealDevice;
      bool isDevelopmentModeEnable = await SafeDevice.isDevelopmentModeEnable;
      bool isJailBroken = await SafeDevice.isJailBroken;

      bool isMockLocation = false;
      String mockLocationDetails = 'Not checked';
      
      try {
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 5),
          ),
        );
        
        isMockLocation = position.isMocked;
        mockLocationDetails = isMockLocation 
            ? '⛔ DETECTED' 
            : '✅ Clean';
        
      } catch (e) {
        mockLocationDetails = '⚠️ Error: ${e.toString()}';
        if (kDebugMode) {
          print('[FakeGPS] Position check error: $e');
        }
      }

      if (kDebugMode) {
        print('[FakeGPS] ');
        print('[FakeGPS] 📊 Detection Results:');
        print('[FakeGPS] ├─ Is Real Device: ${isRealDevice ? "✅ Yes" : "❌ No (Emulator)"}');
        print('[FakeGPS] ├─ Dev Mode Enabled: ${isDevelopmentModeEnable ? "⚠️ Yes" : "✅ No"}');
        print('[FakeGPS] ├─ Is Rooted/Jailbroken: ${isJailBroken ? "⚠️ Yes" : "✅ No"}');
        print('[FakeGPS] └─ Mock Location: $mockLocationDetails');
        print('[FakeGPS] ');
      }

      bool shouldBlock = false;
      String blockReason = '';

      if (_relaxedMode) {
        
        if (kDebugMode) {
          print('[FakeGPS] 😌 RELAXED MODE - Only blocking critical threats');
        }

        if (isMockLocation) {
          shouldBlock = true;
          blockReason = 'Mock location detected (Fake GPS app)';
          if (kDebugMode) {
            print('[FakeGPS] ⛔ CRITICAL THREAT: $blockReason');
          }
        }
        
        else if (!isRealDevice && !kDebugMode) {
          shouldBlock = true;
          blockReason = 'Emulator detected in production mode';
          if (kDebugMode) {
            print('[FakeGPS] ⚠️  HIGH RISK: $blockReason');
          }
        }
        
        else if (isDevelopmentModeEnable) {
          if (kDebugMode) {
            print('[FakeGPS] ℹ️  Developer mode enabled - ALLOWED (normal for dev devices)');
          }
        }
        
        else if (isJailBroken) {
          if (kDebugMode) {
            print('[FakeGPS] ⚠️  Device is rooted - ALLOWED (but logged)');
          }
        }

      } else {
        
        if (kDebugMode) {
          print('[FakeGPS] 🔒 STRICT MODE - Multiple threat detection');
        }

        if (isMockLocation) {
          shouldBlock = true;
          blockReason = 'Mock location detected';
        } else if (!isRealDevice) {
          shouldBlock = true;
          blockReason = 'Not a real device (emulator)';
        } else if (isJailBroken) {
          shouldBlock = true;
          blockReason = 'Device is rooted/jailbroken';
        } else if (isDevelopmentModeEnable) {
          shouldBlock = true;
          blockReason = 'Developer mode enabled';
        }
      }

      if (shouldBlock) {
        if (kDebugMode) {
          print('[FakeGPS] ');
          print('[FakeGPS] ❌ DECISION: BLOCK');
          print('[FakeGPS] 📝 Reason: $blockReason');
          print('[FakeGPS] ─────────────────────────────────────');
          print('');
        }
      } else {
        if (kDebugMode) {
          print('[FakeGPS] ');
          print('[FakeGPS] ✅ DECISION: ALLOW');
          print('[FakeGPS] 📝 All checks passed or acceptable risks');
          print('[FakeGPS] ─────────────────────────────────────');
          print('');
        }
      }

      _updateStatus(shouldBlock);
      return shouldBlock;

    } catch (e) {
      if (kDebugMode) {
        print('[FakeGPS] ❌ Detection error: $e');
      }
      _updateStatus(false);
      return false;
    }
  }

  void _updateStatus(bool isFake) {
    if (_isFakeGPSDetected != isFake) {
      _isFakeGPSDetected = isFake;
      _notifyListeners(isFake);
    }
  }

  void addListener(Function(bool isFake) listener) {
    if (!_listeners.contains(listener)) {
      _listeners.add(listener);
    }
  }

  void removeListener(Function(bool isFake) listener) {
    _listeners.remove(listener);
  }

  void _notifyListeners(bool isFake) {
    for (var listener in _listeners) {
      try {
        listener(isFake);
      } catch (e) {
        if (kDebugMode) {
          print('[FakeGPS] Listener error: $e');
        }
      }
    }
  }

  Future<bool> isDeviceRooted() async {
    try {
      bool isJailBroken = await SafeDevice.isJailBroken;
      return isJailBroken;
    } catch (e) {
      if (kDebugMode) {
        print('[FakeGPS] Root check error: $e');
      }
      return false;
    }
  }

  Future<Map<String, dynamic>> performSecurityCheck() async {
    try {
      final bool isBypassActive = _disableSecurityCheck || 
                                   _isDeviceWhitelisted() || 
                                   (kDebugMode && _bypassInDebug);

      if (isBypassActive) {
        return {
          'is_fake_gps_detected': false,
          'is_rooted': false,
          'is_real_device': true,
          'is_dev_mode_enabled': false,
          'is_mock_location': false,
          'is_safe': true,
          'risk_level': 'BYPASSED',
          'mode': _relaxedMode ? 'RELAXED' : 'STRICT',
          'bypass_reason': _disableSecurityCheck 
              ? 'Security disabled' 
              : _isDeviceWhitelisted() 
                  ? 'Whitelisted device' 
                  : 'Debug mode',
          'timestamp': DateTime.now().toIso8601String(),
        };
      }

      final isFakeGPS = await checkFakeGPS();
      final isRooted = await isDeviceRooted();
      final isRealDevice = await SafeDevice.isRealDevice;
      final isDevelopmentModeEnable = await SafeDevice.isDevelopmentModeEnable;

      bool isMockLocation = false;
      try {
        Position position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 5),
          ),
        );
        isMockLocation = position.isMocked;
      } catch (e) {
        if (kDebugMode) {
          print('[FakeGPS] Position check error: $e');
        }
      }

      String riskLevel = 'LOW';
      if (isMockLocation) {
        riskLevel = 'CRITICAL';
      } else if (!isRealDevice) {
        riskLevel = 'HIGH';
      } else if (isRooted) {
        riskLevel = 'MEDIUM';
      } else if (isDevelopmentModeEnable) {
        riskLevel = 'LOW';
      }

      return {
        'is_fake_gps_detected': isFakeGPS,
        'is_rooted': isRooted,
        'is_real_device': isRealDevice,
        'is_dev_mode_enabled': isDevelopmentModeEnable,
        'is_mock_location': isMockLocation,
        'is_safe': !isFakeGPS,
        'risk_level': riskLevel,
        'mode': _relaxedMode ? 'RELAXED' : 'STRICT',
        'timestamp': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      return {
        'error': e.toString(),
        'is_safe': false,
        'risk_level': 'ERROR',
        'timestamp': DateTime.now().toIso8601String(),
      };
    }
  }

  Future<void> dispose() async {
    stopContinuousCheck();
    _listeners.clear();
  }

  Future<bool> forceRecheck() async {
    if (kDebugMode) {
      print('[FakeGPS] 🔄 Force recheck triggered');
    }
    return await checkFakeGPS();
  }

  String getSecurityStatusMessage() {
    if (_disableSecurityCheck) {
      return '⚠️ Security Disabled (Testing)';
    }
    if (_isDeviceWhitelisted()) {
      return '✅ Whitelisted Device';
    }
    if (kDebugMode && _bypassInDebug) {
      return '🐛 Debug Mode Bypass';
    }
    if (_isFakeGPSDetected) {
      return '🚨 Fake GPS Detected';
    }
    return '✅ Security Normal';
  }
}