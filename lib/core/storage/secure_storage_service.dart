import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

/// Service for handling secure storage operations
/// This wraps the FlutterSecureStorage to provide app-specific methods
class SecureStorageService {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
  
  /// Save access token to secure storage
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: AppConstants.accessTokenKey, value: token);
  }
  
  /// Get access token from secure storage
  Future<String?> getAccessToken() async {
    return await _storage.read(key: AppConstants.accessTokenKey);
  }
  
  /// Save refresh token to secure storage
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: AppConstants.refreshTokenKey, value: token);
  }
  
  /// Get refresh token from secure storage
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: AppConstants.refreshTokenKey);
  }
  
  /// Save user data to secure storage
  Future<void> saveUserData(String userData) async {
    await _storage.write(key: AppConstants.userDataKey, value: userData);
  }
  
  /// Get user data from secure storage
  Future<String?> getUserData() async {
    return await _storage.read(key: AppConstants.userDataKey);
  }
  
  /// Save language preference
  Future<void> saveLanguage(String language) async {
    await _storage.write(key: AppConstants.languageKey, value: language);
  }
  
  /// Get language preference
  Future<String?> getLanguage() async {
    return await _storage.read(key: AppConstants.languageKey);
  }
  
  /// Check if user is logged in (has access token)
  Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }
  
  /// Clear all stored data (useful for logout)
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
  
  /// Delete specific key
  Future<void> deleteKey(String key) async {
    await _storage.delete(key: key);
  }
}
