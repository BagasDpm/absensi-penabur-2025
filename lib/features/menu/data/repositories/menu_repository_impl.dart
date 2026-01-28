part of '../../menu.dart';

class MenuRepositoryImpl implements MenuRepository {
  final MenuRemoteDataSource remoteDataSource;

  MenuRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<PayrollEntity>> getPayrollHistory() async {
    try {
      final payrollModels = await remoteDataSource.getPayrollHistory();
      return payrollModels.cast<PayrollEntity>();
    } catch (e) {
      throw Exception('Failed to get payroll history: $e');
    }
  }

  @override
  Future<PayrollEntity> getPayrollDetail(String id) async {
    try {
      final payrollModel = await remoteDataSource.getPayrollDetail(id);
      return payrollModel;
    } catch (e) {
      throw Exception('Failed to get payroll detail: $e');
    }
  }

  @override
  Future<void> downloadPayrollSlip(String id) async {
    try {
      await remoteDataSource.downloadPayrollSlip(id);
    } catch (e) {
      throw Exception('Failed to download payroll slip: $e');
    }
  }

  @override
  Future<List<CutiEntity>> getCutiHistory() async {
    try {
      final cutiModels = await remoteDataSource.getCutiHistory();
      return cutiModels;
    } catch (e) {
      throw Exception('Failed to get cuti history: $e');
    }
  }

  @override
  Future<List<CutiSaldoEntity>> getCutiSaldo() async {
    try {
      final cutiSaldoModels = await remoteDataSource.getCutiSaldo();
      return cutiSaldoModels;
    } catch (e) {
      throw Exception('Failed to get cuti saldo: $e');
    }
  }

  @override
  Future<void> submitCutiRequest({
    required String jenisCuti,
    required DateTime tanggalMulai,
    required DateTime tanggalSelesai,
    required String alasan,
  }) async {
    try {
      await remoteDataSource.submitCutiRequest(
        jenisCuti: jenisCuti,
        tanggalMulai: tanggalMulai,
        tanggalSelesai: tanggalSelesai,
        alasan: alasan,
      );
    } catch (e) {
      throw Exception('Failed to submit cuti request: $e');
    }
  }

  @override
  Future<void> cancelCutiRequest(String cutiId) async {
    try {
      await remoteDataSource.cancelCutiRequest(cutiId);
    } catch (e) {
      throw Exception('Failed to cancel cuti request: $e');
    }
  }

  @override
  Future<List<TicketEntity>> getTickets() async {
    try {
      final ticketModels = await remoteDataSource.getTickets();
      return ticketModels;
    } catch (e) {
      throw Exception('Failed to get tickets: $e');
    }
  }

  @override
  Future<TicketEntity> getTicketDetail(String ticketId) async {
    try {
      final ticketModel = await remoteDataSource.getTicketDetail(ticketId);
      return ticketModel;
    } catch (e) {
      throw Exception('Failed to get ticket detail: $e');
    }
  }

  @override
  Future<void> createTicket({
    required String judul,
    required String deskripsi,
    required String kategori,
    required String prioritas,
    List<String>? attachments,
  }) async {
    try {
      await remoteDataSource.createTicket(
        judul: judul,
        deskripsi: deskripsi,
        kategori: kategori,
        prioritas: prioritas,
        attachments: attachments,
      );
    } catch (e) {
      throw Exception('Failed to create ticket: $e');
    }
  }

  @override
  Future<void> addTicketComment({
    required String ticketId,
    required String pesan,
    List<String>? attachments,
  }) async {
    try {
      await remoteDataSource.addTicketComment(
        ticketId: ticketId,
        pesan: pesan,
        attachments: attachments,
      );
    } catch (e) {
      throw Exception('Failed to add ticket comment: $e');
    }
  }

  @override
  Future<void> closeTicket(String ticketId) async {
    try {
      await remoteDataSource.closeTicket(ticketId);
    } catch (e) {
      throw Exception('Failed to close ticket: $e');
    }
  }
}