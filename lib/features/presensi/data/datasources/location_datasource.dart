part of '../../presensi.dart';

class LocationDataSource {
  static const List<Map<String, dynamic>> _defaultOfficeLocations = [
    {
      'id': 'penabur_jakarta_pusat',
      'name': 'BPK PENABUR Jakarta Pusat',
      'address': 'Jl. Diponegoro No. 74, Jakarta Pusat',
      'latitude': -6.19797,
      'longitude': 106.84758,
      'radius_in_meters': 100.0,
      'is_active': true,
      'description': 'Kantor Pusat BPK PENABUR Jakarta',
    },
    {
      'id': 'penabur_kelapa_gading',
      'name': 'BPK PENABUR Kelapa Gading',
      'address': 'Jl. Bulevard Raya, Kelapa Gading, Jakarta Utara',
      'latitude': -6.1516,
      'longitude': 106.9065,
      'radius_in_meters': 150.0,
      'is_active': true,
      'description': 'Sekolah PENABUR Kelapa Gading',
    },
    {
      'id': 'penabur_cirebon',
      'name': 'BPK PENABUR Cirebon',
      'address': 'Jl. Dr. Wahidin Sudirohusodo No. 2, Cirebon',
      'latitude': -6.7320,
      'longitude': 108.5520,
      'radius_in_meters': 120.0,
      'is_active': true,
      'description': 'Sekolah PENABUR Cirebon',
    },
  ];

  Future<List<OfficeLocationModel>> getOfficeLocations() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    try {
      return _defaultOfficeLocations
          .map((json) => OfficeLocationModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to load office locations: $e');
    }
  }

  Future<Position> getCurrentPosition() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('GPS tidak aktif. Silakan aktifkan GPS untuk melakukan presensi.');
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Izin lokasi ditolak. Silakan berikan izin lokasi di pengaturan.');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Izin lokasi ditolak permanen. Silakan aktifkan di pengaturan aplikasi.');
      }

      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error getting location: $e');
      }
      rethrow;
    }
  }

  double calculateDistance(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return Geolocator.distanceBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    );
  }

  bool isWithinRadius({
    required double userLatitude,
    required double userLongitude,
    required double officeLatitude,
    required double officeLongitude,
    required double radiusInMeters,
  }) {
    final distance = calculateDistance(
      userLatitude,
      userLongitude,
      officeLatitude,
      officeLongitude,
    );
    
    return distance <= radiusInMeters;
  }

  Future<OfficeLocationModel?> findNearestOffice({
    required double userLatitude,
    required double userLongitude,
  }) async {
    final offices = await getOfficeLocations();
    
    OfficeLocationModel? nearestOffice;
    double nearestDistance = double.infinity;
    
    for (final office in offices) {
      if (!office.isActive) continue;
      
      final distance = calculateDistance(
        userLatitude,
        userLongitude,
        office.latitude,
        office.longitude,
      );
      
      if (distance < nearestDistance) {
        nearestDistance = distance;
        nearestOffice = office;
      }
    }
    
    return nearestOffice;
  }
}