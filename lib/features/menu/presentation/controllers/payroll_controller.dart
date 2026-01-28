part of '../../menu.dart';

class PayrollController extends GetxController {
  final MenuRepository repository;

  PayrollController({required this.repository});

  final _isLoading = false.obs;
  final _payrollHistory = <PayrollEntity>[].obs;
  final _selectedPayroll = Rxn<PayrollEntity>();
  final _selectedYear = DateTime.now().year.obs;

  bool get isLoading => _isLoading.value;
  List<PayrollEntity> get payrollHistory => _payrollHistory;
  PayrollEntity? get selectedPayroll => _selectedPayroll.value;
  int get selectedYear => _selectedYear.value;

  List<PayrollEntity> get filteredPayrollHistory {
    return _payrollHistory.where((payroll) => payroll.tahun == selectedYear).toList();
  }

  List<int> get availableYears {
    final years = _payrollHistory.map((p) => p.tahun).toSet().toList();
    years.sort((a, b) => b.compareTo(a));
    return years;
  }

  double get totalIncomeThisYear {
    return filteredPayrollHistory.fold(0.0, (sum, payroll) => sum + payroll.totalGaji);
  }

  double get averageIncomePerMonth {
    final filtered = filteredPayrollHistory;
    return filtered.isEmpty ? 0.0 : totalIncomeThisYear / filtered.length;
  }

  @override
  void onInit() {
    super.onInit();
    loadPayrollHistory();
  }

  Future<void> loadPayrollHistory() async {
    try {
      _isLoading.value = true;
      final payrolls = await repository.getPayrollHistory();
      _payrollHistory.assignAll(payrolls);
    } catch (e) {
      AppUtils.showError('Gagal memuat riwayat payroll: ${e.toString()}');
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshData() async {
    await loadPayrollHistory();
  }

  void selectYear(int year) {
    _selectedYear.value = year;
  }

  void viewPayrollDetail(PayrollEntity payroll) {
    _selectedPayroll.value = payroll;
    Get.toNamed('/payroll-detail', arguments: payroll.id);
  }

  Future<void> downloadPayrollSlip(String payrollId) async {
    try {
      AppUtils.showLoading();
      await repository.downloadPayrollSlip(payrollId);
      AppUtils.hideLoading();
      AppUtils.showSuccess('Slip gaji berhasil diunduh');
    } catch (e) {
      AppUtils.hideLoading();
      AppUtils.showError('Gagal mengunduh slip gaji: ${e.toString()}');
    }
  }

  String formatCurrency(double amount) {
    return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )}';
  }

  String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'dibayar':
        return 'success';
      case 'pending':
        return 'warning';
      case 'ditolak':
        return 'error';
      default:
        return 'info';
    }
  }

  Color getStatusColorValue(String status) {
    switch (status.toLowerCase()) {
      case 'dibayar':
        return AppColors.success;
      case 'pending':
        return AppColors.warning;
      case 'ditolak':
        return AppColors.error;
      default:
        return AppColors.info;
    }
  }

  List<PayrollDetailEntity> getIncomeDetails(PayrollEntity payroll) {
    return payroll.details.where((detail) => detail.tipe == 'income').toList();
  }

  List<PayrollDetailEntity> getDeductionDetails(PayrollEntity payroll) {
    return payroll.details.where((detail) => detail.tipe == 'deduction').toList();
  }

  double getTotalIncome(PayrollEntity payroll) {
    return getIncomeDetails(payroll).fold(0.0, (sum, detail) => sum + detail.jumlah);
  }

  double getTotalDeduction(PayrollEntity payroll) {
    return getDeductionDetails(payroll).fold(0.0, (sum, detail) => sum + detail.jumlah);
  }

  void exportPayrollData() {
    AppUtils.showSnackbar('Export', 'Fitur export akan segera tersedia');
  }

  void sharePayrollSlip(String payrollId) {
    AppUtils.showSnackbar('Share', 'Fitur share akan segera tersedia');
  }
}