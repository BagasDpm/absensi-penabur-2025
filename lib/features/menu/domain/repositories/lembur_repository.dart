part of '../../menu.dart';

abstract class LemburRepository {
  Future<void> submitLemburRequest({
    required String karyawanId,
    required List<LemburDetailEntity> details,
  });

  Future<List<LemburHistoryEntity>> getLemburHistory(String karyawanId);

  Future<void> cancelLemburRequest(String lemburId);
}