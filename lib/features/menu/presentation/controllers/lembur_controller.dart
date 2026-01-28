part of '../../menu.dart';

class LemburController extends GetxController {
  final LemburRepository repository;

  LemburController({required this.repository});

  // State variables
  final _isLoading = false.obs;
  final _isSubmitting = false.obs;
  final _lemburHistory = <LemburHistoryEntity>[].obs;
  
  // Form state for multiple entries
  final _lemburEntries = <LemburDetailEntity>[].obs;
  
  // Single entry form controllers
  final tanggalKegiatanController = TextEditingController();
  final jamMulaiController = TextEditingController();
  final jamSelesaiController = TextEditingController();
  final keteranganController = TextEditingController();
  
  // Selected values for current entry
  final _selectedTanggalKegiatan = Rx<DateTime?>(null);
  final _selectedJamMulai = Rx<TimeOfDay?>(null);
  final _selectedJamSelesai = Rx<TimeOfDay?>(null);
  final _isHariLibur = false.obs;

  // Getters
  bool get isLoading => _isLoading.value;
  bool get isSubmitting => _isSubmitting.value;
  List<LemburHistoryEntity> get lemburHistory => _lemburHistory;
  List<LemburDetailEntity> get lemburEntries => _lemburEntries;
  DateTime? get selectedTanggalKegiatan => _selectedTanggalKegiatan.value;
  TimeOfDay? get selectedJamMulai => _selectedJamMulai.value;
  TimeOfDay? get selectedJamSelesai => _selectedJamSelesai.value;
  bool get isHariLibur => _isHariLibur.value;
  
  bool get canAddEntry => 
      _selectedTanggalKegiatan.value != null &&
      _selectedJamMulai.value != null &&
      _selectedJamSelesai.value != null &&
      keteranganController.text.trim().isNotEmpty;
  
  bool get canSubmit => _lemburEntries.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    loadLemburHistory();
  }

  @override
  void onClose() {
    tanggalKegiatanController.dispose();
    jamMulaiController.dispose();
    jamSelesaiController.dispose();
    keteranganController.dispose();
    super.onClose();
  }

  Future<void> loadLemburHistory() async {
    try {
      _isLoading.value = true;
      
      const karyawanId = 'd31c2c68-1eb4-4c7d-afc2-67d08dae27ad';
      
      final history = await repository.getLemburHistory(karyawanId);
      _lemburHistory.assignAll(history);
      
    } catch (e) {
      AppUtils.showError('Gagal memuat history lembur: ${e.toString()}');
    } finally {
      _isLoading.value = false;
    }
  }

  /// Refresh data
  Future<void> refreshData() async {
    await loadLemburHistory();
  }

  /// Select tanggal kegiatan
  void selectTanggalKegiatan(DateTime date) {
    _selectedTanggalKegiatan.value = date;
    tanggalKegiatanController.text = AppUtils.formatDate(date);
  }

  /// Select jam mulai
  void selectJamMulai(TimeOfDay time) {
    _selectedJamMulai.value = time;
    jamMulaiController.text = '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  /// Select jam selesai
  void selectJamSelesai(TimeOfDay time) {
    _selectedJamSelesai.value = time;
    jamSelesaiController.text = '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  /// Toggle hari libur
  void toggleHariLibur(bool value) {
    _isHariLibur.value = value;
  }

  /// Add entry to list
  void addEntry() {
    if (!canAddEntry) {
      AppUtils.showError('Mohon lengkapi semua field');
      return;
    }

    final entry = LemburDetailEntity(
      tanggalKegiatanStart: AppUtils.formatDateForApi(_selectedTanggalKegiatan.value!),
      tanggalKegiatanEnd: AppUtils.formatDateForApi(_selectedTanggalKegiatan.value!),
      jamMulai: jamMulaiController.text,
      jamSelesai: jamSelesaiController.text,
      keterangan: keteranganController.text.trim(),
      hariLibur: _isHariLibur.value,
    );

    _lemburEntries.add(entry);
    clearCurrentEntry();
    AppUtils.showSuccess('Entry lembur ditambahkan');
  }

  /// Remove entry from list
  void removeEntry(int index) {
    if (index >= 0 && index < _lemburEntries.length) {
      _lemburEntries.removeAt(index);
      AppUtils.showSuccess('Entry lembur dihapus');
    }
  }

  /// Clear current entry form
  void clearCurrentEntry() {
    _selectedTanggalKegiatan.value = null;
    _selectedJamMulai.value = null;
    _selectedJamSelesai.value = null;
    _isHariLibur.value = false;
    
    tanggalKegiatanController.clear();
    jamMulaiController.clear();
    jamSelesaiController.clear();
    keteranganController.clear();
  }

  /// Clear all entries
  void clearAllEntries() {
    _lemburEntries.clear();
    clearCurrentEntry();
  }

  /// Submit lembur request
  Future<void> submitLemburRequest() async {
    if (!canSubmit) {
      AppUtils.showError('Tambahkan minimal 1 entry lembur');
      return;
    }

    try {
      _isSubmitting.value = true;
      
      const karyawanId = 'd31c2c68-1eb4-4c7d-afc2-67d08dae27ad';
      
      await repository.submitLemburRequest(
        karyawanId: karyawanId,
        details: _lemburEntries,
      );

      AppUtils.showSuccess('Pengajuan lembur berhasil dikirim');
      clearAllEntries();
      await refreshData();
      Get.back(); // Return to previous page
      
    } catch (e) {
      AppUtils.showError('Gagal mengajukan lembur: ${e.toString()}');
    } finally {
      _isSubmitting.value = false;
    }
  }

  /// Pick date
  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedTanggalKegiatan.value ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (picked != null) {
      selectTanggalKegiatan(picked);
    }
  }

  /// Pick time
  Future<void> pickTime(BuildContext context, bool isStartTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStartTime 
          ? (_selectedJamMulai.value ?? TimeOfDay.now())
          : (_selectedJamSelesai.value ?? TimeOfDay.now()),
    );
    
    if (picked != null) {
      if (isStartTime) {
        selectJamMulai(picked);
      } else {
        // Validate that end time is after start time
        if (_selectedJamMulai.value != null) {
          final startMinutes = _selectedJamMulai.value!.hour * 60 + _selectedJamMulai.value!.minute;
          final endMinutes = picked.hour * 60 + picked.minute;
          
          if (endMinutes <= startMinutes) {
            AppUtils.showError('Jam selesai harus setelah jam mulai');
            return;
          }
        }
        selectJamSelesai(picked);
      }
    }
  }

  /// Get status color based on hari libur
  /// Karena API tidak mengirimkan status approval, kita gunakan isHariLibur sebagai indikator
  Color getStatusColor(bool isHariLibur) {
    return isHariLibur ? AppColors.warning : AppColors.success;
  }

  /// Get status text based on hari libur
  String getStatusText(bool isHariLibur) {
    return isHariLibur ? 'Hari Libur' : 'Hari Kerja';
  }

  /// Filter history by hari libur
  List<LemburHistoryEntity> get hariLiburHistory {
    return _lemburHistory.where((h) => h.isHariLibur).toList();
  }

  List<LemburHistoryEntity> get hariKerjaHistory {
    return _lemburHistory.where((h) => !h.isHariLibur).toList();
  }

  /// Sort history by date (newest first)
  List<LemburHistoryEntity> get sortedHistory {
    final list = List<LemburHistoryEntity>.from(_lemburHistory);
    list.sort((a, b) {
      try {
        final dateA = DateTime.parse(a.tanggalStart);
        final dateB = DateTime.parse(b.tanggalStart);
        return dateB.compareTo(dateA); // Newest first
      } catch (e) {
        return 0;
      }
    });
    return list;
  }
}