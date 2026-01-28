part of '../../menu.dart';

class CutiController extends GetxController {
  final MenuRepository repository;

  CutiController({required this.repository});

  final _isLoading = false.obs;
  final _isSubmitting = false.obs;
  final _cutiHistory = <CutiEntity>[].obs;
  final _cutiSaldo = <CutiSaldoEntity>[].obs;
  
  final jenisCutiController = TextEditingController();
  final tanggalMulaiController = TextEditingController();
  final tanggalSelesaiController = TextEditingController();
  final alasanController = TextEditingController();
  
  final _selectedJenisCuti = ''.obs;
  final _selectedTanggalMulai = Rxn<DateTime>();
  final _selectedTanggalSelesai = Rxn<DateTime>();
  final _calculatedDays = 0.obs;

  final _formValid = false.obs;

  bool get isLoading => _isLoading.value;
  bool get isSubmitting => _isSubmitting.value;
  List<CutiEntity> get cutiHistory => _cutiHistory;
  List<CutiSaldoEntity> get cutiSaldo => _cutiSaldo;
  String get selectedJenisCuti => _selectedJenisCuti.value;
  DateTime? get selectedTanggalMulai => _selectedTanggalMulai.value;
  DateTime? get selectedTanggalSelesai => _selectedTanggalSelesai.value;
  int get calculatedDays => _calculatedDays.value;
  bool get formValid => _formValid.value;

  final List<String> jenisCutiOptions = [
    'Cuti Tahunan',
    'Cuti Sakit',
    'Cuti Melahirkan',
    'Cuti Menikah',
    'Cuti Besar',
    'Cuti Khusus',
  ];

  @override
  void onInit() {
    super.onInit();
    loadCutiData();
    setupFormValidation();
  }

  @override
  void onClose() {
    jenisCutiController.dispose();
    tanggalMulaiController.dispose();
    tanggalSelesaiController.dispose();
    alasanController.dispose();
    super.onClose();
  }

  Future<void> loadCutiData() async {
    try {
      _isLoading.value = true;
      final results = await Future.wait([
        repository.getCutiHistory(),
        repository.getCutiSaldo(),
      ]);
      
      _cutiHistory.assignAll(results[0] as List<CutiEntity>);
      _cutiSaldo.assignAll(results[1] as List<CutiSaldoEntity>);
    } catch (e) {
      AppUtils.showError('Gagal memuat data cuti: ${e.toString()}');
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshData() async {
    await loadCutiData();
  }

  void setupFormValidation() {
    ever(_selectedJenisCuti, (_) => validateForm());
    ever(_selectedTanggalMulai, (_) => validateForm());
    ever(_selectedTanggalSelesai, (_) => validateForm());
    
    alasanController.addListener(validateForm);
  }

  void validateForm() {
    _formValid.value = _selectedJenisCuti.value.isNotEmpty &&
        _selectedTanggalMulai.value != null &&
        _selectedTanggalSelesai.value != null &&
        alasanController.text.trim().isNotEmpty &&
        _calculatedDays.value > 0;
  }

  void selectJenisCuti(String jenis) {
    _selectedJenisCuti.value = jenis;
    jenisCutiController.text = jenis;
  }

  void selectTanggalMulai(DateTime date) {
    _selectedTanggalMulai.value = date;
    tanggalMulaiController.text = AppUtils.formatDate(date);
    calculateDays();
  }

  void selectTanggalSelesai(DateTime date) {
    _selectedTanggalSelesai.value = date;
    tanggalSelesaiController.text = AppUtils.formatDate(date);
    calculateDays();
  }

  void calculateDays() {
    if (_selectedTanggalMulai.value != null && _selectedTanggalSelesai.value != null) {
      final difference = _selectedTanggalSelesai.value!.difference(_selectedTanggalMulai.value!).inDays + 1;
      _calculatedDays.value = difference > 0 ? difference : 0;
    } else {
      _calculatedDays.value = 0;
    }
  }

  Future<void> submitCutiRequest() async {
    if (!formValid) {
      AppUtils.showError('Mohon lengkapi semua field yang diperlukan');
      return;
    }

    try {
      _isSubmitting.value = true;
      
      await repository.submitCutiRequest(
        jenisCuti: _selectedJenisCuti.value,
        tanggalMulai: _selectedTanggalMulai.value!,
        tanggalSelesai: _selectedTanggalSelesai.value!,
        alasan: alasanController.text.trim(),
      );

      AppUtils.showSuccess('Pengajuan cuti berhasil dikirim');
      clearForm();
      await refreshData();
      Get.back();
      
    } catch (e) {
      AppUtils.showError('Gagal mengajukan cuti: ${e.toString()}');
    } finally {
      _isSubmitting.value = false;
    }
  }

  Future<void> cancelCutiRequest(String cutiId) async {
    try {
      AppUtils.showLoading();
      await repository.cancelCutiRequest(cutiId);
      AppUtils.hideLoading();
      AppUtils.showSuccess('Pengajuan cuti berhasil dibatalkan');
      await refreshData();
    } catch (e) {
      AppUtils.hideLoading();
      AppUtils.showError('Gagal membatalkan cuti: ${e.toString()}');
    }
  }

  void clearForm() {
    _selectedJenisCuti.value = '';
    _selectedTanggalMulai.value = null;
    _selectedTanggalSelesai.value = null;
    _calculatedDays.value = 0;
    
    jenisCutiController.clear();
    tanggalMulaiController.clear();
    tanggalSelesaiController.clear();
    alasanController.clear();
  }

  String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'disetujui':
        return 'success';
      case 'pending':
      case 'menunggu':
        return 'warning';
      case 'ditolak':
        return 'error';
      default:
        return 'info';
    }
  }

  Color getStatusColorValue(String status) {
    switch (status.toLowerCase()) {
      case 'disetujui':
        return AppColors.success;
      case 'pending':
      case 'menunggu':
        return AppColors.warning;
      case 'ditolak':
        return AppColors.error;
      default:
        return AppColors.info;
    }
  }

  bool canCancelRequest(CutiEntity cuti) {
    return cuti.status.toLowerCase() == 'pending' || cuti.status.toLowerCase() == 'menunggu';
  }

  int getSisaSaldo(String jenisCuti) {
    final saldo = _cutiSaldo.firstWhere(
      (s) => s.jenisCuti == jenisCuti,
      orElse: () => const CutiSaldoEntity(
        jenisCuti: '',
        saldoAwal: 0,
        sudahDigunakan: 0,
        sisaSaldo: 0,
        tahun: '',
      ),
    );
    return saldo.sisaSaldo;
  }

  bool isValidDateRange() {
    if (_selectedTanggalMulai.value == null || _selectedTanggalSelesai.value == null) {
      return false;
    }
    return _selectedTanggalSelesai.value!.isAfter(_selectedTanggalMulai.value!) ||
           _selectedTanggalSelesai.value!.isAtSameMomentAs(_selectedTanggalMulai.value!);
  }

  bool isSufficientSaldo() {
    if (_selectedJenisCuti.value.isEmpty) return true;
    final sisaSaldo = getSisaSaldo(_selectedJenisCuti.value);
    return sisaSaldo >= _calculatedDays.value;
  }

  Future<void> pickDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate 
          ? (_selectedTanggalMulai.value ?? DateTime.now())
          : (_selectedTanggalSelesai.value ?? _selectedTanggalMulai.value ?? DateTime.now()),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (picked != null) {
      if (isStartDate) {
        selectTanggalMulai(picked);
        if (_selectedTanggalSelesai.value != null && 
            _selectedTanggalSelesai.value!.isBefore(picked)) {
          _selectedTanggalSelesai.value = null;
          tanggalSelesaiController.clear();
        }
      } else {
        if (_selectedTanggalMulai.value != null && 
            picked.isBefore(_selectedTanggalMulai.value!)) {
          AppUtils.showError('Tanggal selesai tidak boleh sebelum tanggal mulai');
          return;
        }
        selectTanggalSelesai(picked);
      }
    }
  }

  List<CutiEntity> get pendingRequests {
    return _cutiHistory.where((cuti) => 
      cuti.status.toLowerCase() == 'pending' || 
      cuti.status.toLowerCase() == 'menunggu'
    ).toList();
  }

  List<CutiEntity> get approvedRequests {
    return _cutiHistory.where((cuti) => 
      cuti.status.toLowerCase() == 'disetujui'
    ).toList();
  }

  List<CutiEntity> get rejectedRequests {
    return _cutiHistory.where((cuti) => 
      cuti.status.toLowerCase() == 'ditolak'
    ).toList();
  }
}