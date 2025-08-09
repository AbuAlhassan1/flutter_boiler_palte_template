/// Application constants
class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://your-api-base-url.com/api/';
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  
  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String languageKey = 'language';
  
  // API Endpoints
  static const String loginEndpoint = 'auth/login';
  static const String refreshTokenEndpoint = 'auth/refresh';
  static const String logoutEndpoint = 'auth/logout';
  static const String userProfileEndpoint = 'user/profile';
  
  // Error Messages
  static const String networkErrorMessage = 'Network error occurred';
  static const String serverErrorMessage = 'Server error occurred';
  static const String cacheErrorMessage = 'Cache error occurred';
  static const String authErrorMessage = 'Authentication failed';
  static const String generalErrorMessage = 'Something went wrong';
  
  // Route Names
  static const String splashRoute = '/splash';
  static const String loginRoute = '/login';
  static const String homeRoute = '/home';
}
