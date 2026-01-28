part of '../../menu.dart';

abstract class LemburRemoteDataSource {
  Future<void> submitLemburRequest(LemburRequestModel request);
  Future<List<LemburHistoryModel>> getLemburHistory(String karyawanId);
  Future<void> cancelLemburRequest(String lemburId);
}

class LemburRemoteDataSourceImpl implements LemburRemoteDataSource {
  final String baseUrl = 'https://plims.bpkpenaburjakarta.or.id/6DftW0';

  @override
  Future<void> submitLemburRequest(LemburRequestModel request) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/index.php'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (kDebugMode) {
          print('✅ Lembur request submitted successfully');
        }
      } else {
        throw Exception('Failed to submit lembur request: ${response.statusCode}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error submitting lembur: $e');
      }
      throw Exception('Gagal mengirim pengajuan lembur: $e');
    }
  }

  @override
  Future<List<LemburHistoryModel>> getLemburHistory(String karyawanId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/index.php?karyawanId=$karyawanId'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Parse response yang dibungkus dalam object dengan field 'status' dan 'data'
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        
        // Ambil array data dari field 'data'
        final List<dynamic> jsonData = jsonResponse['data'] ?? [];
        
        return jsonData
            .map((json) => LemburHistoryModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to load lembur history: ${response.statusCode}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error loading lembur history: $e');
      }
      // Return empty list instead of throwing to allow graceful handling
      return [];
    }
  }

  @override
  Future<void> cancelLemburRequest(String lemburId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      if (kDebugMode) {
        print('⚠️ Cancel lembur endpoint not implemented yet');
      }
      
      throw Exception('Cancel lembur belum tersedia');
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error canceling lembur: $e');
      }
      rethrow;
    }
  }
}