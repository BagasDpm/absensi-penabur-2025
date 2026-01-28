part of '../../menu.dart';

class TicketingController extends GetxController {
  final MenuRepository repository;

  TicketingController({required this.repository});

  final _isLoading = false.obs;
  final _isSubmitting = false.obs;
  final _tickets = <TicketEntity>[].obs;
  final _selectedTicket = Rxn<TicketEntity>();
  
  final judulController = TextEditingController();
  final deskripsiController = TextEditingController();
  final pesanController = TextEditingController();
  
  final _selectedKategori = ''.obs;
  final _selectedPrioritas = ''.obs;
  final _selectedFilter = 'All'.obs;

  final _formValid = false.obs;

  bool get isLoading => _isLoading.value;
  bool get isSubmitting => _isSubmitting.value;
  List<TicketEntity> get tickets => _tickets;
  TicketEntity? get selectedTicket => _selectedTicket.value;
  String get selectedKategori => _selectedKategori.value;
  String get selectedPrioritas => _selectedPrioritas.value;
  String get selectedFilter => _selectedFilter.value;
  bool get formValid => _formValid.value;

  final List<String> kategoriOptions = [
    'IT Support',
    'HR Request',
    'Facility Management',
    'Finance',
    'Access Request',
    'Training',
    'Other',
  ];

  final List<String> prioritasOptions = [
    'Low',
    'Medium',
    'High',
    'Critical',
  ];

  final List<String> filterOptions = [
    'All',
    'Open',
    'In Progress',
    'Resolved',
    'Closed',
  ];

  List<TicketEntity> get filteredTickets {
    if (_selectedFilter.value == 'All') {
      return _tickets;
    }
    return _tickets.where((ticket) => 
      ticket.status.toLowerCase() == _selectedFilter.value.toLowerCase()
    ).toList();
  }

  List<TicketEntity> get openTickets {
    return _tickets.where((ticket) => 
      ticket.status.toLowerCase() == 'open'
    ).toList();
  }

  List<TicketEntity> get inProgressTickets {
    return _tickets.where((ticket) => 
      ticket.status.toLowerCase() == 'in progress'
    ).toList();
  }

  List<TicketEntity> get resolvedTickets {
    return _tickets.where((ticket) => 
      ticket.status.toLowerCase() == 'resolved' ||
      ticket.status.toLowerCase() == 'closed'
    ).toList();
  }

  @override
  void onInit() {
    super.onInit();
    loadTickets();
    setupFormValidation();
  }

  @override
  void onClose() {
    judulController.dispose();
    deskripsiController.dispose();
    pesanController.dispose();
    super.onClose();
  }

  Future<void> loadTickets() async {
    try {
      _isLoading.value = true;
      final tickets = await repository.getTickets();
      _tickets.assignAll(tickets);
    } catch (e) {
      AppUtils.showError('Gagal memuat tiket: ${e.toString()}');
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshData() async {
    await loadTickets();
  }

  void setupFormValidation() {
    ever(_selectedKategori, (_) => validateForm());
    ever(_selectedPrioritas, (_) => validateForm());
    
    judulController.addListener(validateForm);
    deskripsiController.addListener(validateForm);
  }

  void validateForm() {
    _formValid.value = judulController.text.trim().isNotEmpty &&
        deskripsiController.text.trim().isNotEmpty &&
        _selectedKategori.value.isNotEmpty &&
        _selectedPrioritas.value.isNotEmpty;
  }

  void selectKategori(String kategori) {
    _selectedKategori.value = kategori;
  }

  void selectPrioritas(String prioritas) {
    _selectedPrioritas.value = prioritas;
  }

  void selectFilter(String filter) {
    _selectedFilter.value = filter;
  }

  Future<void> createTicket() async {
    if (!formValid) {
      AppUtils.showError('Mohon lengkapi semua field yang diperlukan');
      return;
    }

    try {
      _isSubmitting.value = true;
      
      await repository.createTicket(
        judul: judulController.text.trim(),
        deskripsi: deskripsiController.text.trim(),
        kategori: _selectedKategori.value,
        prioritas: _selectedPrioritas.value,
      );

      AppUtils.showSuccess('Tiket berhasil dibuat');
      clearForm();
      await refreshData();
      Get.back();
      
    } catch (e) {
      AppUtils.showError('Gagal membuat tiket: ${e.toString()}');
    } finally {
      _isSubmitting.value = false;
    }
  }

  Future<void> addComment(String ticketId) async {
    if (pesanController.text.trim().isEmpty) {
      AppUtils.showError('Pesan tidak boleh kosong');
      return;
    }

    try {
      _isSubmitting.value = true;
      
      await repository.addTicketComment(
        ticketId: ticketId,
        pesan: pesanController.text.trim(),
      );

      AppUtils.showSuccess('Komentar berhasil ditambahkan');
      pesanController.clear();
      await refreshTicketDetail(ticketId);
      
    } catch (e) {
      AppUtils.showError('Gagal menambahkan komentar: ${e.toString()}');
    } finally {
      _isSubmitting.value = false;
    }
  }

  Future<void> closeTicket(String ticketId) async {
    try {
      AppUtils.showLoading();
      await repository.closeTicket(ticketId);
      AppUtils.hideLoading();
      AppUtils.showSuccess('Tiket berhasil ditutup');
      await refreshData();
    } catch (e) {
      AppUtils.hideLoading();
      AppUtils.showError('Gagal menutup tiket: ${e.toString()}');
    }
  }

  Future<void> viewTicketDetail(String ticketId) async {
    try {
      _isLoading.value = true;
      final ticket = await repository.getTicketDetail(ticketId);
      _selectedTicket.value = ticket;
      Get.toNamed('/ticket-detail', arguments: ticketId);
    } catch (e) {
      AppUtils.showError('Gagal memuat detail tiket: ${e.toString()}');
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshTicketDetail(String ticketId) async {
    try {
      final ticket = await repository.getTicketDetail(ticketId);
      _selectedTicket.value = ticket;
      
      final index = _tickets.indexWhere((t) => t.id == ticketId);
      if (index != -1) {
        _tickets[index] = ticket;
      }
    } catch (e) {
      AppUtils.showError('Gagal memuat detail tiket: ${e.toString()}');
    }
  }

  void clearForm() {
    _selectedKategori.value = '';
    _selectedPrioritas.value = '';
    
    judulController.clear();
    deskripsiController.clear();
    pesanController.clear();
  }

  String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return 'info';
      case 'in progress':
        return 'warning';
      case 'resolved':
        return 'success';
      case 'closed':
        return 'success';
      default:
        return 'info';
    }
  }

  Color getStatusColorValue(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return AppColors.info;
      case 'in progress':
        return AppColors.warning;
      case 'resolved':
        return AppColors.success;
      case 'closed':
        return AppColors.success;
      default:
        return AppColors.info;
    }
  }

  Color getPriorityColorValue(String prioritas) {
    switch (prioritas.toLowerCase()) {
      case 'low':
        return AppColors.success;
      case 'medium':
        return AppColors.warning;
      case 'high':
        return AppColors.error;
      case 'critical':
        return Colors.red.shade800;
      default:
        return AppColors.info;
    }
  }

  bool canCloseTicket(TicketEntity ticket) {
    return ticket.status.toLowerCase() != 'closed' && 
           ticket.status.toLowerCase() != 'resolved';
  }

  bool canAddComment(TicketEntity ticket) {
    return ticket.status.toLowerCase() != 'closed';
  }

  String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} hari yang lalu';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} jam yang lalu';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} menit yang lalu';
    } else {
      return 'Baru saja';
    }
  }

  int get totalTickets => _tickets.length;
  int get openTicketCount => openTickets.length;
  int get inProgressTicketCount => inProgressTickets.length;
  int get resolvedTicketCount => resolvedTickets.length;
}