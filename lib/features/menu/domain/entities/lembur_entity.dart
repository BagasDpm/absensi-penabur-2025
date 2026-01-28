part of '../../menu.dart';

class LemburDetailEntity {
  final String tanggalKegiatanStart;
  final String tanggalKegiatanEnd;
  final String jamMulai;
  final String jamSelesai;
  final String keterangan;
  final bool hariLibur;

  const LemburDetailEntity({
    required this.tanggalKegiatanStart,
    required this.tanggalKegiatanEnd,
    required this.jamMulai,
    required this.jamSelesai,
    required this.keterangan,
    required this.hariLibur,
  });

  double get durasiJam {
    try {
      final start = _parseTime(jamMulai);
      final end = _parseTime(jamSelesai);
      final difference = end.difference(start);
      return difference.inMinutes / 60.0;
    } catch (e) {
      return 0.0;
    }
  }

  DateTime _parseTime(String time) {
    final parts = time.split(':');
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }
}

class LemburHistoryEntity {
  final String id;
  final String karyawanId;
  final String tanggalStart;
  final String tanggalEnd;
  final String jamMulai;
  final String jamSelesai;
  final String keterangan;
  final bool isHariLibur;
  final String createdAt;
  final String updatedAt;

  const LemburHistoryEntity({
    required this.id,
    required this.karyawanId,
    required this.tanggalStart,
    required this.tanggalEnd,
    required this.jamMulai,
    required this.jamSelesai,
    required this.keterangan,
    required this.isHariLibur,
    required this.createdAt,
    required this.updatedAt,
  });

  double get durasiJam {
    try {
      final start = _parseTime(jamMulai);
      final end = _parseTime(jamSelesai);
      final difference = end.difference(start);
      return difference.inMinutes / 60.0;
    } catch (e) {
      return 0.0;
    }
  }

  DateTime _parseTime(String time) {
    final parts = time.split(':');
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  String get formattedDate {
    try {
      final date = DateTime.parse(tanggalStart);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return tanggalStart;
    }
  }

  String get statusText {
    return isHariLibur ? 'Hari Libur' : 'Hari Kerja';
  }
}