part of '../../calendar.dart';

class CalendarRemoteDataSource {
  static const String _companyEventsBaseUrl = 'https://calendar.devbpkpenaburjakarta.my.id/api';
  static const String _companyEventsEndpoint = '/event';
  static const String _holidaysBaseUrl = 'https://api-harilibur.vercel.app/api';

  Future<List<CompanyEventModel>> getCompanyEvents() async {
    try {
      if (kDebugMode) {
        print('Fetching company events from: $_companyEventsBaseUrl$_companyEventsEndpoint');
      }
      
      final response = await http.get(
        Uri.parse('$_companyEventsBaseUrl$_companyEventsEndpoint'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 15));

      if (kDebugMode) {
        print('Company events API response status: ${response.statusCode}');
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        
        if (responseData['success'] == true && responseData['data'] != null) {
          final List<dynamic> eventsData = responseData['data'];
          
          final events = eventsData
              .map((eventJson) => CompanyEventModel.fromJson(eventJson))
              .toList();

          if (kDebugMode) {
            print('Successfully parsed ${events.length} company events');
          }

          return events;
        } else {
          throw Exception('API returned success=false: ${responseData['message'] ?? 'Unknown error'}');
        }
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } on SocketException {
      throw Exception('Network error: Please check your internet connection');
    } on FormatException catch (e) {
      if (kDebugMode) {
        print('JSON parsing error: $e');
      }
      throw Exception('Invalid response format from server');
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching company events: $e');
      }
      rethrow;
    }
  }

  Future<List<HolidayModel>> getNationalHolidays(int year) async {
    try {
      if (kDebugMode) {
        print('Fetching national holidays for year: $year');
      }
      
      final response = await http.get(
        Uri.parse('$_holidaysBaseUrl?year=$year'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 15));

      if (kDebugMode) {
        print('National holidays API response status: ${response.statusCode}');
      }

      if (response.statusCode == 200) {
        final dynamic responseData = jsonDecode(response.body);
        
        List<HolidayModel> holidays = [];
        
        if (responseData is Map<String, dynamic>) {
          if (responseData.containsKey('data') && responseData['data'] is List) {
            final List<dynamic> holidaysData = responseData['data'];
            holidays = holidaysData
                .map((holidayJson) => _parseHolidayFromApi(holidayJson))
                .where((holiday) => holiday != null)
                .cast<HolidayModel>()
                .toList();
          } else if (responseData.containsKey('holidays') && responseData['holidays'] is List) {
            final List<dynamic> holidaysData = responseData['holidays'];
            holidays = holidaysData
                .map((holidayJson) => _parseHolidayFromApi(holidayJson))
                .where((holiday) => holiday != null)
                .cast<HolidayModel>()
                .toList();
          } else {
            final holiday = _parseHolidayFromApi(responseData);
            if (holiday != null) {
              holidays = [holiday];
            }
          }
        } else if (responseData is List) {
          holidays = responseData
              .map((holidayJson) => _parseHolidayFromApi(holidayJson))
              .where((holiday) => holiday != null)
              .cast<HolidayModel>()
              .toList();
        }

        if (kDebugMode) {
          print('Successfully parsed ${holidays.length} national holidays');
        }

        return holidays;
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } on SocketException {
      throw Exception('Network error: Please check your internet connection');
    } on FormatException catch (e) {
      if (kDebugMode) {
        print('JSON parsing error: $e');
      }
      throw Exception('Invalid response format from holidays API');
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching national holidays: $e');
      }
      
      return _getFallbackHolidays(year);
    }
  }

  HolidayModel? _parseHolidayFromApi(dynamic holidayJson) {
    try {
      if (holidayJson is! Map<String, dynamic>) {
        return null;
      }

      String name = '';
      String dateStr = '';
      String description = '';
      String type = 'public';

      // Try different field names for name
      if (holidayJson.containsKey('name')) {
        name = holidayJson['name'].toString();
      } else if (holidayJson.containsKey('holiday_name')) {
        name = holidayJson['holiday_name'].toString();
      } else if (holidayJson.containsKey('title')) {
        name = holidayJson['title'].toString();
      }

      // Try different field names for date
      if (holidayJson.containsKey('date')) {
        dateStr = holidayJson['date'].toString();
      } else if (holidayJson.containsKey('holiday_date')) {
        dateStr = holidayJson['holiday_date'].toString();
      } else if (holidayJson.containsKey('tanggal')) {
        dateStr = holidayJson['tanggal'].toString();
      }

      if (dateStr.isNotEmpty) {
        final parts = dateStr.split('-');
        if (parts.length == 3) {
          final year = parts[0];
          final month = parts[1].padLeft(2, '0');
          final day = parts[2].padLeft(2, '0');
          dateStr = '$year-$month-$day';
        }
      }

      if (holidayJson.containsKey('description')) {
        description = holidayJson['description'].toString();
      } else if (holidayJson.containsKey('keterangan')) {
        description = holidayJson['keterangan'].toString();
      }

      // Try different field names for type
      if (holidayJson.containsKey('type')) {
        type = holidayJson['type'].toString();
      } else if (holidayJson.containsKey('jenis')) {
        type = holidayJson['jenis'].toString();
      } else if (holidayJson.containsKey('is_national_holiday')) {
        type = holidayJson['is_national_holiday'] == true ? 'national' : 'public';
      }

      if (name.isEmpty || dateStr.isEmpty) {
        if (kDebugMode) {
          print('Skipping holiday - missing name or date: $holidayJson');
        }
        return null;
      }

      // 🔥 FIX: Better date parsing with error handling
      DateTime date;
      try {
        date = DateTime.parse(dateStr);
      } catch (e) {
        if (kDebugMode) {
          print('Failed to parse date "$dateStr": $e');
        }
        return null;
      }
      
      return HolidayModel(
        name: name,
        date: date,
        description: description,
        type: type,
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error parsing holiday: $e');
        print('Holiday JSON: $holidayJson');
      }
      return null;
    }
  }

  List<HolidayModel> _getFallbackHolidays(int year) {
    return [
      HolidayModel(
        name: 'Tahun Baru',
        date: DateTime(year, 1, 1),
        description: 'Tahun Baru Masehi',
        type: 'public',
      ),
      HolidayModel(
        name: 'Hari Kemerdekaan RI',
        date: DateTime(year, 8, 17),
        description: 'Hari Kemerdekaan Republik Indonesia',
        type: 'public',
      ),
      HolidayModel(
        name: 'Hari Natal',
        date: DateTime(year, 12, 25),
        description: 'Hari Raya Natal',
        type: 'public',
      ),
    ];
  }

  Future<bool> isServiceAvailable() async {
    try {
      final response = await http.head(
        Uri.parse(_companyEventsBaseUrl),
      ).timeout(const Duration(seconds: 5));
      
      return response.statusCode < 500;
    } catch (e) {
      if (kDebugMode) {
        print('Service availability check failed: $e');
      }
      return false;
    }
  }
}