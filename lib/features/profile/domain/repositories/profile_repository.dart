part of '../../profile.dart';

abstract class ProfileRepository {
  List<ProfileMenuEntity> getProfileMenus();
  
  Future<void> logout();
  
  Future<String> getAppVersion();
  
  Future<Map<String, String>> getAboutSasInfo();
  
  Future<Map<String, dynamic>> getAppInfo();
  
  Future<List<Map<String, dynamic>>> getFAQData();
  
  Future<bool> checkLoginStatus();
  
  Future<void> refreshUserData();
  
  Future<void> sendFeedback(String message, String type);
  
  Future<void> reportBug(String description, String steps);
}