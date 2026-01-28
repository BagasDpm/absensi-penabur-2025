part of '../../menu.dart';

class PayrollModel extends PayrollEntity {
  const PayrollModel({
    required super.id,
    required super.bulan,
    required super.tahun,
    required super.gajiPokok,
    required super.tunjangan,
    required super.potongan,
    required super.totalGaji,
    required super.status,
    required super.tanggalBayar,
    required super.details,
  });

  factory PayrollModel.fromJson(Map<String, dynamic> json) {
    return PayrollModel(
      id: json['id'] ?? '',
      bulan: json['bulan'] ?? '',
      tahun: json['tahun'] ?? DateTime.now().year,
      gajiPokok: (json['gaji_pokok'] ?? 0).toDouble(),
      tunjangan: (json['tunjangan'] ?? 0).toDouble(),
      potongan: (json['potongan'] ?? 0).toDouble(),
      totalGaji: (json['total_gaji'] ?? 0).toDouble(),
      status: json['status'] ?? '',
      tanggalBayar: DateTime.tryParse(json['tanggal_bayar'] ?? '') ?? DateTime.now(),
      details: (json['details'] as List<dynamic>?)
          ?.map((item) => PayrollDetailModel.fromJson(item))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bulan': bulan,
      'tahun': tahun,
      'gaji_pokok': gajiPokok,
      'tunjangan': tunjangan,
      'potongan': potongan,
      'total_gaji': totalGaji,
      'status': status,
      'tanggal_bayar': tanggalBayar.toIso8601String(),
      'details': details.map((detail) => (detail as PayrollDetailModel).toJson()).toList(),
    };
  }
}

class PayrollDetailModel extends PayrollDetailEntity {
  const PayrollDetailModel({
    required super.kategori,
    required super.nama,
    required super.jumlah,
    required super.tipe,
  });

  factory PayrollDetailModel.fromJson(Map<String, dynamic> json) {
    return PayrollDetailModel(
      kategori: json['kategori'] ?? '',
      nama: json['nama'] ?? '',
      jumlah: (json['jumlah'] ?? 0).toDouble(),
      tipe: json['tipe'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kategori': kategori,
      'nama': nama,
      'jumlah': jumlah,
      'tipe': tipe,
    };
  }
}

class CutiModel extends CutiEntity {
  const CutiModel({
    required super.id,
    required super.jenisCuti,
    required super.tanggalMulai,
    required super.tanggalSelesai,
    required super.jumlahHari,
    required super.alasan,
    required super.status,
    super.catatanAtasan,
    required super.tanggalPengajuan,
    super.approvedBy,
    super.tanggalApproval,
  });

  factory CutiModel.fromJson(Map<String, dynamic> json) {
    return CutiModel(
      id: json['id'] ?? '',
      jenisCuti: json['jenis_cuti'] ?? '',
      tanggalMulai: DateTime.tryParse(json['tanggal_mulai'] ?? '') ?? DateTime.now(),
      tanggalSelesai: DateTime.tryParse(json['tanggal_selesai'] ?? '') ?? DateTime.now(),
      jumlahHari: json['jumlah_hari'] ?? 0,
      alasan: json['alasan'] ?? '',
      status: json['status'] ?? '',
      catatanAtasan: json['catatan_atasan'],
      tanggalPengajuan: DateTime.tryParse(json['tanggal_pengajuan'] ?? '') ?? DateTime.now(),
      approvedBy: json['approved_by'],
      tanggalApproval: json['tanggal_approval'] != null 
          ? DateTime.tryParse(json['tanggal_approval']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jenis_cuti': jenisCuti,
      'tanggal_mulai': tanggalMulai.toIso8601String(),
      'tanggal_selesai': tanggalSelesai.toIso8601String(),
      'jumlah_hari': jumlahHari,
      'alasan': alasan,
      'status': status,
      'catatan_atasan': catatanAtasan,
      'tanggal_pengajuan': tanggalPengajuan.toIso8601String(),
      'approved_by': approvedBy,
      'tanggal_approval': tanggalApproval?.toIso8601String(),
    };
  }
}

class CutiSaldoModel extends CutiSaldoEntity {
  const CutiSaldoModel({
    required super.jenisCuti,
    required super.saldoAwal,
    required super.sudahDigunakan,
    required super.sisaSaldo,
    required super.tahun,
  });

  factory CutiSaldoModel.fromJson(Map<String, dynamic> json) {
    return CutiSaldoModel(
      jenisCuti: json['jenis_cuti'] ?? '',
      saldoAwal: json['saldo_awal'] ?? 0,
      sudahDigunakan: json['sudah_digunakan'] ?? 0,
      sisaSaldo: json['sisa_saldo'] ?? 0,
      tahun: json['tahun'] ?? DateTime.now().year.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jenis_cuti': jenisCuti,
      'saldo_awal': saldoAwal,
      'sudah_digunakan': sudahDigunakan,
      'sisa_saldo': sisaSaldo,
      'tahun': tahun,
    };
  }
}

class TicketModel extends TicketEntity {
  const TicketModel({
    required super.id,
    required super.judul,
    required super.deskripsi,
    required super.kategori,
    required super.prioritas,
    required super.status,
    required super.tanggalBuat,
    super.tanggalSelesai,
    super.assignedTo,
    required super.comments,
    required super.attachments,
  });

  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(
      id: json['id'] ?? '',
      judul: json['judul'] ?? '',
      deskripsi: json['deskripsi'] ?? '',
      kategori: json['kategori'] ?? '',
      prioritas: json['prioritas'] ?? '',
      status: json['status'] ?? '',
      tanggalBuat: DateTime.tryParse(json['tanggal_buat'] ?? '') ?? DateTime.now(),
      tanggalSelesai: json['tanggal_selesai'] != null 
          ? DateTime.tryParse(json['tanggal_selesai']) 
          : null,
      assignedTo: json['assigned_to'],
      comments: (json['comments'] as List<dynamic>?)
          ?.map((item) => TicketCommentModel.fromJson(item))
          .toList() ?? [],
      attachments: List<String>.from(json['attachments'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'deskripsi': deskripsi,
      'kategori': kategori,
      'prioritas': prioritas,
      'status': status,
      'tanggal_buat': tanggalBuat.toIso8601String(),
      'tanggal_selesai': tanggalSelesai?.toIso8601String(),
      'assigned_to': assignedTo,
      'comments': comments.map((comment) => (comment as TicketCommentModel).toJson()).toList(),
      'attachments': attachments,
    };
  }
}

class TicketCommentModel extends TicketCommentEntity {
  const TicketCommentModel({
    required super.id,
    required super.ticketId,
    required super.pengirim,
    required super.pesan,
    required super.tanggal,
    required super.attachments,
  });

  factory TicketCommentModel.fromJson(Map<String, dynamic> json) {
    return TicketCommentModel(
      id: json['id'] ?? '',
      ticketId: json['ticket_id'] ?? '',
      pengirim: json['pengirim'] ?? '',
      pesan: json['pesan'] ?? '',
      tanggal: DateTime.tryParse(json['tanggal'] ?? '') ?? DateTime.now(),
      attachments: List<String>.from(json['attachments'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ticket_id': ticketId,
      'pengirim': pengirim,
      'pesan': pesan,
      'tanggal': tanggal.toIso8601String(),
      'attachments': attachments,
    };
  }
}
