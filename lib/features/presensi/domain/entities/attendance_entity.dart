part of '../../presensi.dart';

class AttendanceEntity {
  final int? id;                    
  final String email;               
  final String lokasi;              
  final String checkIn;             
  final String? checkOut;           
  final DateTime? createdAt;        
  final DateTime? updatedAt;        
  
  final String? deviceId;           
  final String? deviceInfo;         
  final Map<String, dynamic>? securityCheck;  
  final String? qrToken;            

  const AttendanceEntity({
    this.id,
    required this.email,
    required this.lokasi,
    required this.checkIn,
    this.checkOut,
    this.createdAt,
    this.updatedAt,
    this.deviceId,
    this.deviceInfo,
    this.securityCheck,
    this.qrToken,
  });

  bool get hasCheckedOut => checkOut != null && checkOut!.isNotEmpty;

  DateTime? get checkInTime {
    if (createdAt == null) return null;
    try {
      final parts = checkIn.split(':');
      if (parts.length != 3) return null;
      
      return DateTime(
        createdAt!.year,
        createdAt!.month,
        createdAt!.day,
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );
    } catch (e) {
      return null;
    }
  }

  DateTime? get checkOutTime {
    if (updatedAt == null || checkOut == null) return null;
    try {
      final parts = checkOut!.split(':');
      if (parts.length != 3) return null;
      
      return DateTime(
        updatedAt!.year,
        updatedAt!.month,
        updatedAt!.day,
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );
    } catch (e) {
      return null;
    }
  }

  double? get workDurationHours {
    if (!hasCheckedOut || checkInTime == null || checkOutTime == null) {
      return null;
    }
    
    final duration = checkOutTime!.difference(checkInTime!);
    return duration.inMinutes / 60;
  }

  String get formattedWorkDuration {
    final hours = workDurationHours;
    if (hours == null) return '-';
    
    final totalMinutes = (hours * 60).round();
    final h = totalMinutes ~/ 60;
    final m = totalMinutes % 60;
    
    if (h > 0 && m > 0) {
      return '$h jam $m menit';
    } else if (h > 0) {
      return '$h jam';
    } else {
      return '$m menit';
    }
  }

  bool get isLate {
    final time = checkInTime;
    if (time == null) return false;
    
    final hour = time.hour;
    final minute = time.minute;
    
    return hour > 8 || (hour == 8 && minute > 0);
  }

  AttendanceEntity copyWith({
    int? id,
    String? email,
    String? lokasi,
    String? checkIn,
    String? checkOut,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? deviceId,
    String? deviceInfo,
    Map<String, dynamic>? securityCheck,
    String? qrToken,
  }) {
    return AttendanceEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      lokasi: lokasi ?? this.lokasi,
      checkIn: checkIn ?? this.checkIn,
      checkOut: checkOut ?? this.checkOut,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      securityCheck: securityCheck ?? this.securityCheck,
      qrToken: qrToken ?? this.qrToken,
    );
  }

  @override
  String toString() {
    return 'AttendanceEntity(id: $id, email: $email, lokasi: $lokasi, '
        'checkIn: $checkIn, checkOut: $checkOut, '
        'createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is AttendanceEntity &&
      other.id == id &&
      other.email == email &&
      other.lokasi == lokasi &&
      other.checkIn == checkIn &&
      other.checkOut == checkOut;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      email.hashCode ^
      lokasi.hashCode ^
      checkIn.hashCode ^
      checkOut.hashCode;
  }
}