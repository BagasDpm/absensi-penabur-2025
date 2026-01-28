part of '../../menu.dart';

class LemburRepositoryImpl implements LemburRepository {
  final LemburRemoteDataSource remoteDataSource;

  LemburRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> submitLemburRequest({
    required String karyawanId,
    required List<LemburDetailEntity> details,
  }) async {
    try {
      final detailModels = details
          .map((entity) => LemburDetailModel(
                tanggalKegiatanStart: entity.tanggalKegiatanStart,
                tanggalKegiatanEnd: entity.tanggalKegiatanEnd,
                jamMulai: entity.jamMulai,
                jamSelesai: entity.jamSelesai,
                keterangan: entity.keterangan,
                hariLibur: entity.hariLibur,
              ))
          .toList();

      final request = LemburRequestModel(
        karyawanId: karyawanId,
        details: detailModels,
      );

      await remoteDataSource.submitLemburRequest(request);
    } catch (e) {
      throw Exception('Repository error: $e');
    }
  }

  @override
  Future<List<LemburHistoryEntity>> getLemburHistory(String karyawanId) async {
    try {
      final models = await remoteDataSource.getLemburHistory(karyawanId);
      return models.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Repository error: $e');
    }
  }

  @override
  Future<void> cancelLemburRequest(String lemburId) async {
    try {
      await remoteDataSource.cancelLemburRequest(lemburId);
    } catch (e) {
      throw Exception('Repository error: $e');
    }
  }
}