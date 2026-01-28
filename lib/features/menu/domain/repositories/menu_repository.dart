part of '../../menu.dart';

abstract class MenuRepository {
  Future<List<PayrollEntity>> getPayrollHistory();
  Future<PayrollEntity> getPayrollDetail(String id);
  Future<void> downloadPayrollSlip(String id);

  Future<List<CutiEntity>> getCutiHistory();
  Future<List<CutiSaldoEntity>> getCutiSaldo();
  Future<void> submitCutiRequest({
    required String jenisCuti,
    required DateTime tanggalMulai,
    required DateTime tanggalSelesai,
    required String alasan,
  });
  Future<void> cancelCutiRequest(String cutiId);

  Future<List<TicketEntity>> getTickets();
  Future<TicketEntity> getTicketDetail(String ticketId);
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