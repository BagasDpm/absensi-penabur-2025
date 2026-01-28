part of '../../calendar.dart';

class CalendarController extends GetxController {
  final CalendarRepository _repository;

  CalendarController({required CalendarRepository repository})
      : _repository = repository;

  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;
  final Rx<CalendarFormat> _calendarFormat = CalendarFormat.month.obs;
  final Rx<DateTime> _focusedDay = DateTime.now().obs;
  final Rx<DateTime?> _selectedDay = DateTime.now().obs;
  final RxList<HolidayEntity> _nationalHolidays = <HolidayEntity>[].obs;
  final RxList<CompanyEventEntity> _companyEvents = <CompanyEventEntity>[].obs;
  final RxList<dynamic> _selectedEvents = <dynamic>[].obs;

  final Map<String, List<dynamic>> _eventsCache = {};
  
  bool _isDataLoaded = false;

  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;
  CalendarFormat get calendarFormat => _calendarFormat.value;
  DateTime get focusedDay => _focusedDay.value;
  DateTime? get selectedDay => _selectedDay.value;
  List<HolidayEntity> get nationalHolidays => _nationalHolidays;
  List<CompanyEventEntity> get companyEvents => _companyEvents;
  List<dynamic> get selectedEvents => _selectedEvents;


  @override
  void onReady() {
    super.onReady();
    if (!_isDataLoaded) {
      loadCalendarData();
    } else {
      if (kDebugMode) {
        print('Calendar data already loaded, skipping fetch');
      }
    }
  }

  @override
  void onClose() {
    _eventsCache.clear();
    super.onClose();
  }

  Future<void> loadCalendarData() async {
    if (_isLoading.value || _isDataLoaded) {
      return;
    }
    
    try {
      _isLoading.value = true;
      _errorMessage.value = '';

      await Future.wait([
        _loadNationalHolidays().timeout(const Duration(seconds: 8)),
        _loadCompanyEvents().timeout(const Duration(seconds: 8)),
      ]).timeout(const Duration(seconds: 10));

      _isDataLoaded = true;
      _eventsCache.clear();
      _updateSelectedEvents();
    } catch (e) {
      _errorMessage.value = 'Failed to load calendar data';
      if (kDebugMode) {
        print('Calendar load error: $e');
      }
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> _loadNationalHolidays() async {
    try {
      final holidays = await _repository.getNationalHolidays(_focusedDay.value.year);
      if (!isClosed) {
        _nationalHolidays.value = holidays;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error loading holidays: $e');
      }
      if (!isClosed) {
        _nationalHolidays.value = [];
      }
    }
  }

  Future<void> _loadCompanyEvents() async {
    try {
      final events = await _repository.getCompanyEvents();
      if (!isClosed) {
        _companyEvents.value = events;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error loading company events: $e');
      }
      if (!isClosed) {
        _companyEvents.value = [];
      }
    }
  }

  List<dynamic> getEventsForDay(DateTime day) {
    final dateKey = _formatDateKey(day);
    
    if (_eventsCache.containsKey(dateKey)) {
      return _eventsCache[dateKey]!;
    }
    
    if (!_isDataLoaded || (_nationalHolidays.isEmpty && _companyEvents.isEmpty)) {
      return [];
    }
    
    List<dynamic> events = [];
    
    final dayKey = DateTime(day.year, day.month, day.day);
    for (final holiday in _nationalHolidays) {
      final holidayKey = DateTime(holiday.date.year, holiday.date.month, holiday.date.day);
      if (holidayKey.isAtSameMomentAs(dayKey)) {
        events.add(holiday);
      }
    }
    
    for (final event in _companyEvents) {
      if (event.isOnDate(day)) {
        events.add(event);
      }
    }
    
    _eventsCache[dateKey] = events;
    return events;
  }

  String _formatDateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void _updateSelectedEvents() {
    if (_selectedDay.value != null && !isClosed && _isDataLoaded) {
      _selectedEvents.value = getEventsForDay(_selectedDay.value!);
    }
  }

  DateTime? _lastSelectedTime;
  
  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    final now = DateTime.now();
    
    if (_lastSelectedTime != null && 
        now.difference(_lastSelectedTime!).inMilliseconds < 150) {
      return;
    }
    _lastSelectedTime = now;
    
    if (!isSameDay(_selectedDay.value, selectedDay) && !isClosed) {
      _selectedDay.value = selectedDay;
      _focusedDay.value = focusedDay;
      _selectedEvents.value = getEventsForDay(selectedDay);
    }
  }

  void onFormatChanged(CalendarFormat format) {
    if (_calendarFormat.value != format && !isClosed) {
      _calendarFormat.value = format;
      _eventsCache.clear();
    }
  }

  void onPageChanged(DateTime focusedDay) {
    if (!isClosed) {
      _focusedDay.value = focusedDay;
      
      _eventsCache.clear();
      
      if (_isDataLoaded && focusedDay.year != _nationalHolidays.firstOrNull?.date.year) {
        _loadNationalHolidays();
      }
    }
  }

  void goToToday() {
    if (!isClosed) {
      final today = DateTime.now();
      _selectedDay.value = today;
      _focusedDay.value = today;
      _selectedEvents.value = getEventsForDay(today);
    }
  }

  void showEventDetail(dynamic event) {
    if (!isClosed) {
      Get.dialog(
        EventDetailDialog(event: event),
        barrierDismissible: true,
      );
    }
  }

  void showLegends() {
    if (!isClosed) {
      Get.dialog(
        AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
          ),
          title: const Text('Calendar Legends'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLegendItem(
                Icons.public,
                'National Holidays',
                AppColors.error,
                'Government-declared public holidays',
              ),
              const SizedBox(height: 12),
              _buildLegendItem(
                Icons.business,
                'Company Events',
                AppColors.primary,
                'BPK PENABUR internal events and activities',
              ),
              const SizedBox(height: 12),
              _buildLegendItem(
                Icons.star,
                'Featured Events',
                AppColors.warning,
                'Highlighted important events',
              ),
              const SizedBox(height: 12),
              _buildLegendItem(
                Icons.circle,
                'Event Markers',
                AppColors.warning,
                'Small dots indicate events on dates',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Close'),
            ),
          ],
        ),
        barrierDismissible: true,
      );
    }
  }

  Widget _buildLegendItem(IconData icon, String title, Color color, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String formatSelectedDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    const days = [
      'Sunday', 'Monday', 'Tuesday', 'Wednesday', 
      'Thursday', 'Friday', 'Saturday'
    ];
    
    return '${days[date.weekday % 7]}, ${date.day} ${months[date.month - 1]} ${date.year}';
  }
}