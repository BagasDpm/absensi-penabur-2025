part of '../../menu.dart';

abstract class MenuRemoteDataSource {
  Future<List<PayrollModel>> getPayrollHistory();
  Future<PayrollModel> getPayrollDetail(String id);
  Future<void> downloadPayrollSlip(String id);

  Future<List<CutiModel>> getCutiHistory();
  Future<List<CutiSaldoModel>> getCutiSaldo();
  Future<void> submitCutiRequest({
    required String jenisCuti,
    required DateTime tanggalMulai,
    required DateTime tanggalSelesai,
    required String alasan,
  });
  Future<void> cancelCutiRequest(String cutiId);

  Future<List<TicketModel>> getTickets();
  Future<TicketModel> getTicketDetail(String ticketId);
  Future<void> createTicket({
    required String judul,
    required String deskripsi,
    required String kategori,
    required String prioritas,
    List<String>? attachments,
  });
  Future<void> addTicketComment({
    required String ticketId,
    required String pesan,
    List<String>? attachments,
  });
  Future<void> closeTicket(String ticketId);
}

class MenuRemoteDataSourceImpl implements MenuRemoteDataSource {

  @override
  Future<List<PayrollModel>> getPayrollHistory() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    return [
      PayrollModel(
        id: '1',
        bulan: 'Januari',
        tahun: 2025,
        gajiPokok: 8000000,
        tunjangan: 2000000,
        potongan: 500000,
        totalGaji: 9500000,
        status: 'Dibayar',
        tanggalBayar: DateTime(2025, 1, 25),
        details: const [
          PayrollDetailModel(kategori: 'Gaji', nama: 'Gaji Pokok', jumlah: 8000000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Tunjangan', nama: 'Tunjangan Jabatan', jumlah: 1500000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Tunjangan', nama: 'Tunjangan Makan', jumlah: 500000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'BPJS Kesehatan', jumlah: 200000, tipe: 'deduction'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'BPJS Ketenagakerjaan', jumlah: 100000, tipe: 'deduction'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'PPh 21', jumlah: 200000, tipe: 'deduction'),
        ],
      ),
      PayrollModel(
        id: '2',
        bulan: 'Desember',
        tahun: 2024,
        gajiPokok: 8000000,
        tunjangan: 2000000,
        potongan: 500000,
        totalGaji: 9500000,
        status: 'Dibayar',
        tanggalBayar: DateTime(2024, 12, 25),
        details: const [
          PayrollDetailModel(kategori: 'Gaji', nama: 'Gaji Pokok', jumlah: 8000000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Tunjangan', nama: 'Tunjangan Jabatan', jumlah: 1500000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Tunjangan', nama: 'Tunjangan Makan', jumlah: 500000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'BPJS Kesehatan', jumlah: 200000, tipe: 'deduction'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'BPJS Ketenagakerjaan', jumlah: 100000, tipe: 'deduction'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'PPh 21', jumlah: 200000, tipe: 'deduction'),
        ],
      ),
      PayrollModel(
        id: '3',
        bulan: 'November',
        tahun: 2024,
        gajiPokok: 8000000,
        tunjangan: 2000000,
        potongan: 500000,
        totalGaji: 9500000,
        status: 'Dibayar',
        tanggalBayar: DateTime(2024, 11, 25),
        details: const [
          PayrollDetailModel(kategori: 'Gaji', nama: 'Gaji Pokok', jumlah: 8000000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Tunjangan', nama: 'Tunjangan Jabatan', jumlah: 1500000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Tunjangan', nama: 'Tunjangan Makan', jumlah: 500000, tipe: 'income'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'BPJS Kesehatan', jumlah: 200000, tipe: 'deduction'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'BPJS Ketenagakerjaan', jumlah: 100000, tipe: 'deduction'),
          PayrollDetailModel(kategori: 'Potongan', nama: 'PPh 21', jumlah: 200000, tipe: 'deduction'),
        ],
      ),
    ];
  }

  @override
  Future<PayrollModel> getPayrollDetail(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final payrolls = await getPayrollHistory();
    return payrolls.firstWhere((p) => p.id == id);
  }

  @override
  Future<void> downloadPayrollSlip(String id) async {
    await Future.delayed(const Duration(milliseconds: 1000));
  }

  @override
  Future<List<CutiModel>> getCutiHistory() async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    return [
      CutiModel(
        id: '1',
        jenisCuti: 'Cuti Tahunan',
        tanggalMulai: DateTime(2025, 2, 10),
        tanggalSelesai: DateTime(2025, 2, 12),
        jumlahHari: 3,
        alasan: 'Liburan keluarga',
        status: 'Disetujui',
        tanggalPengajuan: DateTime(2025, 1, 15),
        approvedBy: 'Manager HR',
        tanggalApproval: DateTime(2025, 1, 16),
      ),
      CutiModel(
        id: '2',
        jenisCuti: 'Cuti Sakit',
        tanggalMulai: DateTime(2024, 12, 20),
        tanggalSelesai: DateTime(2024, 12, 22),
        jumlahHari: 3,
        alasan: 'Sakit demam',
        status: 'Disetujui',
        tanggalPengajuan: DateTime(2024, 12, 19),
        approvedBy: 'Manager HR',
        tanggalApproval: DateTime(2024, 12, 19),
      ),
      CutiModel(
        id: '3',
        jenisCuti: 'Cuti Tahunan',
        tanggalMulai: DateTime(2025, 3, 15),
        tanggalSelesai: DateTime(2025, 3, 17),
        jumlahHari: 3,
        alasan: 'Acara keluarga',
        status: 'Pending',
        tanggalPengajuan: DateTime(2025, 2, 1),
      ),
    ];
  }

  @override
  Future<List<CutiSaldoModel>> getCutiSaldo() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return const [
      CutiSaldoModel(jenisCuti: 'Cuti Tahunan', saldoAwal: 12, sudahDigunakan: 3, sisaSaldo: 9, tahun: '2025'),
      CutiSaldoModel(jenisCuti: 'Cuti Sakit', saldoAwal: 12, sudahDigunakan: 3, sisaSaldo: 9, tahun: '2025'),
      CutiSaldoModel(jenisCuti: 'Cuti Melahirkan', saldoAwal: 90, sudahDigunakan: 0, sisaSaldo: 90, tahun: '2025'),
    ];
  }

  @override
  Future<void> submitCutiRequest({
    required String jenisCuti,
    required DateTime tanggalMulai,
    required DateTime tanggalSelesai,
    required String alasan,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
  }

  @override
  Future<void> cancelCutiRequest(String cutiId) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<List<TicketModel>> getTickets() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    return [
      TicketModel(
        id: '1',
        judul: 'Masalah Login Sistem',
        deskripsi: 'Tidak bisa login ke sistem HR',
        kategori: 'IT Support',
        prioritas: 'High',
        status: 'Open',
        tanggalBuat: DateTime.now().subtract(const Duration(days: 2)),
        assignedTo: 'IT Support Team',
        comments: [
          TicketCommentModel(
            id: '1',
            ticketId: '1',
            pengirim: 'Joe Flianady',
            pesan: 'Sudah coba reset password tapi masih tidak bisa',
            tanggal: DateTime.now().subtract(const Duration(days: 1)),
            attachments: const [],
          ),
        ],
        attachments: const [],
      ),
      TicketModel(
        id: '2',
        judul: 'Request Akses Folder Shared',
        deskripsi: 'Butuh akses ke folder project baru',
        kategori: 'Access Request',
        prioritas: 'Medium',
        status: 'In Progress',
        tanggalBuat: DateTime.now().subtract(const Duration(days: 5)),
        assignedTo: 'IT Admin',
        comments: const [],
        attachments: const [],
      ),
      TicketModel(
        id: '3',
        judul: 'Printer Tidak Berfungsi',
        deskripsi: 'Printer di lantai 2 tidak bisa print',
        kategori: 'Facility Management',
        prioritas: 'Low',
        status: 'Resolved',
        tanggalBuat: DateTime.now().subtract(const Duration(days: 10)),
        tanggalSelesai: DateTime.now().subtract(const Duration(days: 8)),
        assignedTo: 'Facility Team',
        comments: const [],
        attachments: const [],
      ),
    ];
  }

  @override
  Future<TicketModel> getTicketDetail(String ticketId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final tickets = await getTickets();
    return tickets.firstWhere((t) => t.id == ticketId);
  }

  @override
  Future<void> createTicket({
    required String judul,
    required String deskripsi,
    required String kategori,
    required String prioritas,
    List<String>? attachments,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));
  }

  @override
  Future<void> addTicketComment({
    required String ticketId,
    required String pesan,
    List<String>? attachments,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
  }

  @override
  Future<void> closeTicket(String ticketId) async {
    await Future.delayed(const Duration(milliseconds: 400));
  }


}