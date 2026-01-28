part of '../../presensi.dart';

class AttendanceModel extends AttendanceEntity {
  const AttendanceModel({
    super.id,
    required super.email,
    required super.lokasi,
    required super.checkIn,
    super.checkOut,
    super.createdAt,
    super.updatedAt,
    super.deviceId,
    super.deviceInfo,
    super.securityCheck,
    super.qrToken,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      id: json['id'] as int?,
      email: json['email'] as String,
      lokasi: json['lokasi'] as String,
      checkIn: json['check_in'] as String,
      checkOut: json['check_out'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      deviceId: json['device_id'] as String?,
      deviceInfo: json['device_info'] as String?,
      securityCheck: json['security_check'] as Map<String, dynamic>?,
      qrToken: json['qr_token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'email': email,
      'lokasi': lokasi,
      'check_in': checkIn,
    };

    if (checkOut != null) json['check_out'] = checkOut;
    if (id != null) json['id'] = id;
    if (createdAt != null) json['created_at'] = createdAt!.toIso8601String();
    if (updatedAt != null) json['updated_at'] = updatedAt!.toIso8601String();

    if (deviceId != null) json['device_id'] = deviceId;
    if (deviceInfo != null) json['device_info'] = deviceInfo;
    if (securityCheck != null) json['security_check'] = securityCheck;
    if (qrToken != null) json['qr_token'] = qrToken;

    return json;
  }

  Map<String, dynamic> toCheckInRequest() {
    return {
      'email': email,
      'lokasi': lokasi,
      'check_in': checkIn,
      if (deviceId != null) 'device_id': deviceId,
      if (deviceInfo != null) 'device_info': deviceInfo,
      if (securityCheck != null) 'security_check': securityCheck,
      if (qrToken != null) 'qr_token': qrToken,
    };
  }

  Map<String, dynamic> toCheckOutRequest() {
    return {
      'lokasi': lokasi,
      'check_out': checkOut ?? '',
      if (deviceId != null) 'device_id': deviceId,
      if (deviceInfo != null) 'device_info': deviceInfo,
      if (securityCheck != null) 'security_check': securityCheck,
    };
  }

  factory AttendanceModel.fromEntity(AttendanceEntity entity) {
    return AttendanceModel(
      id: entity.id,
      email: entity.email,
      lokasi: entity.lokasi,
      checkIn: entity.checkIn,
      checkOut: entity.checkOut,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      deviceId: entity.deviceId,
      deviceInfo: entity.deviceInfo,
      securityCheck: entity.securityCheck,
      qrToken: entity.qrToken,
    );
  }

  factory AttendanceModel.empty() {
    return const AttendanceModel(
      email: '',
      lokasi: '',
      checkIn: '',
    );
  }

  factory AttendanceModel.forCheckIn({
    required String email,
    required String lokasi,
    required String checkInTime,
    String? deviceId,
    String? deviceInfo,
    Map<String, dynamic>? securityCheck,
    String? qrToken,
  }) {
    return AttendanceModel(
      email: email,
      lokasi: lokasi,
      checkIn: checkInTime,
      deviceId: deviceId,
      deviceInfo: deviceInfo,
      securityCheck: securityCheck,
      qrToken: qrToken,
    );
  }

  @override
  AttendanceModel copyWith({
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
    return AttendanceModel(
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
}