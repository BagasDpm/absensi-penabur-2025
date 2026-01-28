part of '../../menu.dart';

class LemburDetailModel {
  final String tanggalKegiatanStart;
  final String tanggalKegiatanEnd;
  final String jamMulai;
  final String jamSelesai;
  final String keterangan;
  final bool hariLibur;

  const LemburDetailModel({
    required this.tanggalKegiatanStart,
    required this.tanggalKegiatanEnd,
    required this.jamMulai,
    required this.jamSelesai,
    required this.keterangan,
    required this.hariLibur,
  });

  Map<String, dynamic> toJson() {
    return {
      'tanggalKegiatanStart': tanggalKegiatanStart,
      'tanggalKegiatanEnd': tanggalKegiatanEnd,
      'jamMulai': jamMulai,
      'jamSelesai': jamSelesai,
      'keterangan': keterangan,
      'hariLibur': hariLibur,
    };
  }

  factory LemburDetailModel.fromJson(Map<String, dynamic> json) {
    return LemburDetailModel(
      tanggalKegiatanStart: json['tanggalKegiatanStart'] ?? '',
      tanggalKegiatanEnd: json['tanggalKegiatanEnd'] ?? '',
      jamMulai: json['jamMulai'] ?? '',
      jamSelesai: json['jamSelesai'] ?? '',
      keterangan: json['keterangan'] ?? '',
      hariLibur: json['hariLibur'] ?? false,
    );
  }

  LemburDetailEntity toEntity() {
    return LemburDetailEntity(
      tanggalKegiatanStart: tanggalKegiatanStart,
      tanggalKegiatanEnd: tanggalKegiatanEnd,
      jamMulai: jamMulai,
      jamSelesai: jamSelesai,
      keterangan: keterangan,
      hariLibur: hariLibur,
    );
  }
}

class LemburRequestModel {
  final String karyawanId;
  final List<LemburDetailModel> details;

  const LemburRequestModel({
    required this.karyawanId,
    required this.details,
  });

  Map<String, dynamic> toJson() {
    return {
      'karyawanId': karyawanId,
      'details': details.map((detail) => detail.toJson()).toList(),
    };
  }
}

class LemburHistoryModel {
  final String id;
  final String karyawanId;
  final String tanggalStart;
  final String tanggalEnd;
  final String jamMulai;
  final String jamSelesai;
  final String keterangan;
  final String hariLibur;
  final String createdAt;
  final String updatedAt;

  const LemburHistoryModel({
    required this.id,
    required this.karyawanId,
    required this.tanggalStart,
    required this.tanggalEnd,
    required this.jamMulai,
    required this.jamSelesai,
    required this.keterangan,
    required this.hariLibur,
    required this.createdAt,
    required this.updatedAt,
  });

  factory LemburHistoryModel.fromJson(Map<String, dynamic> json) {
    return LemburHistoryModel(
      id: json['id']?.toString() ?? '',
      karyawanId: json['karyawan_id'] ?? '',
      tanggalStart: json['tanggal_start'] ?? '',
      tanggalEnd: json['tanggal_end'] ?? '',
      jamMulai: json['jam_mulai'] ?? '',
      jamSelesai: json['jam_selesai'] ?? '',
      keterangan: json['keterangan'] ?? '',
      hariLibur: json['hari_libur']?.toString() ?? '0',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  LemburHistoryEntity toEntity() {
    return LemburHistoryEntity(
      id: id,
      karyawanId: karyawanId,
      tanggalStart: tanggalStart,
      tanggalEnd: tanggalEnd,
      jamMulai: jamMulai,
      jamSelesai: jamSelesai,
      keterangan: keterangan,
      isHariLibur: hariLibur == '1',
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}