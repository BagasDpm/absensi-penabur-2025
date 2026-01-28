part of '../../menu.dart';

class PayrollEntity {
  final String id;
  final String bulan;
  final int tahun;
  final double gajiPokok;
  final double tunjangan;
  final double potongan;
  final double totalGaji;
  final String status;
  final DateTime tanggalBayar;
  final List<PayrollDetailEntity> details;

  const PayrollEntity({
    required this.id,
    required this.bulan,
    required this.tahun,
    required this.gajiPokok,
    required this.tunjangan,
    required this.potongan,
    required this.totalGaji,
    required this.status,
    required this.tanggalBayar,
    required this.details,
  });
}

class PayrollDetailEntity {
  final String kategori;
  final String nama;
  final double jumlah;
  final String tipe;

  const PayrollDetailEntity({
    required this.kategori,
    required this.nama,
    required this.jumlah,
    required this.tipe,
  });
}

class CutiEntity {
  final String id;
  final String jenisCuti;
  final DateTime tanggalMulai;
  final DateTime tanggalSelesai;
  final int jumlahHari;
  final String alasan;
  final String status;
  final String? catatanAtasan;
  final DateTime tanggalPengajuan;
  final String? approvedBy;
  final DateTime? tanggalApproval;

  const CutiEntity({
    required this.id,
    required this.jenisCuti,
    required this.tanggalMulai,
    required this.tanggalSelesai,
    required this.jumlahHari,
    required this.alasan,
    required this.status,
    this.catatanAtasan,
    required this.tanggalPengajuan,
    this.approvedBy,
    this.tanggalApproval,
  });
}

class CutiSaldoEntity {
  final String jenisCuti;
  final int saldoAwal;
  final int sudahDigunakan;
  final int sisaSaldo;
  final String tahun;

  const CutiSaldoEntity({
    required this.jenisCuti,
    required this.saldoAwal,
    required this.sudahDigunakan,
    required this.sisaSaldo,
    required this.tahun,
  });
}

class TicketEntity {
  final String id;
  final String judul;
  final String deskripsi;
  final String kategori;
  final String prioritas;
  final String status;
  final DateTime tanggalBuat;
  final DateTime? tanggalSelesai;
  final String? assignedTo;
  final List<TicketCommentEntity> comments;
  final List<String> attachments;

  const TicketEntity({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    required this.prioritas,
    required this.status,
    required this.tanggalBuat,
    this.tanggalSelesai,
    this.assignedTo,
    required this.comments,
    required this.attachments,
  });
}

class TicketCommentEntity {
  final String id;
  final String ticketId;
  final String pengirim;
  final String pesan;
  final DateTime tanggal;
  final List<String> attachments;

  const TicketCommentEntity({
    required this.id,
    required this.ticketId,
    required this.pengirim,
    required this.pesan,
    required this.tanggal,
    required this.attachments,
  });
}