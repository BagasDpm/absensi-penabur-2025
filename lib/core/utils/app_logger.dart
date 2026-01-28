import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

class AppLogger {
  static void logDeviceInfo(String deviceId, {Map<String, dynamic>? additionalData}) {
    if (kDebugMode) {
      developer.log(
        '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        name: 'DeviceInfo',
      );
      developer.log(
        '🔑 Device ID: $deviceId',
        name: 'DeviceInfo',
      );
      
      if (additionalData != null) {
        additionalData.forEach((key, value) {
          developer.log('   📋 $key: $value', name: 'DeviceInfo');
        });
      }
      
      developer.log(
        '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        name: 'DeviceInfo',
      );
    }
  }
  
  static void logApiCall(String endpoint, Map<String, dynamic> payload) {
    if (kDebugMode) {
      developer.log(
        '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        name: 'ApiDebug',
      );
      developer.log(
        '🌐 API Call: $endpoint',
        name: 'ApiDebug',
      );
      developer.log(
        '📦 Payload: $payload',
        name: 'ApiDebug',
      );
      developer.log(
        '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        name: 'ApiDebug',
      );
    }
  }
  
  static void logPresensiAction(String action, {
    String? email,
    String? lokasi,
    String? deviceId,
    String? qrToken,
  }) {
    if (kDebugMode) {
      developer.log(
        '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        name: 'PresensiDebug',
      );
      developer.log(
        '✅ Action: $action',
        name: 'PresensiDebug',
      );
      if (email != null) {
        developer.log('   👤 Email: $email', name: 'PresensiDebug');
      }
      if (lokasi != null) {
        developer.log('   📍 Lokasi: $lokasi', name: 'PresensiDebug');
      }
      if (deviceId != null) {
        developer.log('   🔑 Device ID: $deviceId', name: 'PresensiDebug');
      }
      if (qrToken != null) {
        developer.log('   🎫 QR Token: $qrToken', name: 'PresensiDebug');
      }
      developer.log(
        '   🕐 Timestamp: ${DateTime.now().toIso8601String()}',
        name: 'PresensiDebug',
      );
      developer.log(
        '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━',
        name: 'PresensiDebug',
      );
    }
  }
}