import 'package:dio/dio.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_result_model.dart';
import '../models/user_model.dart';

/// Remote data source interface for authentication
abstract class AuthRemoteDataSource {
  Future<AuthResultModel> login({required String email, required String password});
  Future<void> logout();
  Future<UserModel> getCurrentUser();
  Future<AuthResultModel> refreshToken(String refreshToken);
}

/// Implementation of AuthRemoteDataSource
/// Handles all HTTP requests related to authentication
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;
  
  AuthRemoteDataSourceImpl({required this.dioClient});
  
  @override
  Future<AuthResultModel> login({
    required String email, 
    required String password,
  }) async {
    try {
      final response = await dioClient.dio.post(
        AppConstants.loginEndpoint,
        data: {
          'email': email,
          'password': password,
        },
      );
      
      return AuthResultModel.fromJson(response.data);
    } on DioException {
      rethrow;
    }
  }
  
  @override
  Future<void> logout() async {
    try {
      await dioClient.dio.post(AppConstants.logoutEndpoint);
    } on DioException {
      rethrow;
    }
  }
  
  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await dioClient.dio.get(AppConstants.userProfileEndpoint);
      return UserModel.fromJson(response.data);
    } on DioException {
      rethrow;
    }
  }
  
  @override
  Future<AuthResultModel> refreshToken(String refreshToken) async {
    try {
      final response = await dioClient.dio.post(
        AppConstants.refreshTokenEndpoint,
        data: {
          'refresh_token': refreshToken,
        },
      );
      
      return AuthResultModel.fromJson(response.data);
    } on DioException {
      rethrow;
    }
  }
}
