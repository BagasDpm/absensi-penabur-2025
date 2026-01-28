import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class DeviceIdentifierService {
  static final DeviceIdentifierService _instance = DeviceIdentifierService._internal();
  factory DeviceIdentifierService() => _instance;
  DeviceIdentifierService._internal();

  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();
  
  String? _cachedDeviceId;
  Map<String, dynamic>? _cachedDeviceInfo;

  Future<String> getDeviceId() async {
    if (_cachedDeviceId != null) return _cachedDeviceId!;
    
    try {
      String udid = await FlutterUdid.consistentUdid;
      _cachedDeviceId = udid;
      return udid;
    } catch (e) {
      final deviceInfo = await getDeviceInfo();
      final String fallbackId = _generateFallbackId(deviceInfo);
      _cachedDeviceId = fallbackId;
      return fallbackId;
    }
  }

  Future<String?> getIMEI() async {
    if (!Platform.isAndroid) return null;
    
    try {
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Error getting IMEI: $e');
      }
      return null;
    }
  }

  Future<Map<String, dynamic>> getDeviceInfo() async {
    if (_cachedDeviceInfo != null) return _cachedDeviceInfo!;

    Map<String, dynamic> deviceData = {};

    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
        deviceData = {
          'platform': 'Android',
          'brand': androidInfo.brand,
          'model': androidInfo.model,
          'manufacturer': androidInfo.manufacturer,
          'product': androidInfo.product,
          'device': androidInfo.device,
          'os_version': 'Android ${androidInfo.version.release}',
          'sdk_int': androidInfo.version.sdkInt,
          'is_physical_device': androidInfo.isPhysicalDevice,
        };
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await _deviceInfo.iosInfo;
        deviceData = {
          'platform': 'iOS',
          'brand': 'Apple',
          'model': iosInfo.model,
          'name': iosInfo.name,
          'system_name': iosInfo.systemName,
          'os_version': '${iosInfo.systemName} ${iosInfo.systemVersion}',
          'is_physical_device': iosInfo.isPhysicalDevice,
        };
      }

      _cachedDeviceInfo = deviceData;
      return deviceData;
    } catch (e) {
      if (kDebugMode) {
        print('Error getting device info: $e');
      }
      return {
        'platform': Platform.operatingSystem,
        'error': e.toString(),
      };
    }
  }

  Future<Map<String, dynamic>> getFormattedDeviceInfo() async {
    final deviceInfo = await getDeviceInfo();
    final deviceId = await getDeviceId();
    final imei = await getIMEI();

    return {
      'device_id': deviceId,
      'imei': imei,
      'brand': deviceInfo['brand'] ?? 'Unknown',
      'model': deviceInfo['model'] ?? 'Unknown',
      'os_version': deviceInfo['os_version'] ?? 'Unknown',
      'platform': deviceInfo['platform'] ?? 'Unknown',
      'is_physical_device': deviceInfo['is_physical_device'] ?? true,
    };
  }

  String _generateFallbackId(Map<String, dynamic> deviceInfo) {
    final String rawString = '${deviceInfo['brand']}_'
        '${deviceInfo['model']}_'
        '${deviceInfo['manufacturer']}_'
        '${deviceInfo['product']}_'
        '${deviceInfo['device']}';
    
    final bytes = utf8.encode(rawString);
    final hash = sha256.convert(bytes);
    return hash.toString();
  }

  Future<bool> isEmulator() async {
    final deviceInfo = await getDeviceInfo();
    return deviceInfo['is_physical_device'] == false;
  }

  void clearCache() {
    _cachedDeviceId = null;
    _cachedDeviceInfo = null;
  }
}