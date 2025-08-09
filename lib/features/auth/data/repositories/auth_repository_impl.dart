import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../domain/entities/auth_result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

/// Implementation of AuthRepository
/// This is the data layer implementation that bridges domain and data layers
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SecureStorageService secureStorage;
  
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
  });
  
  @override
  Future<Either<Failure, AuthResult>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await remoteDataSource.login(
        email: email, 
        password: password,
      );
      
      // Save tokens to secure storage
      await secureStorage.saveAccessToken(result.accessToken);
      await secureStorage.saveRefreshToken(result.refreshToken);
      
      return Right(result.toEntity());
    } on DioException catch (e) {
      return Left(AppUtils.handleDioError(e));
    } catch (e) {
      return Left(AppUtils.handleException(e));
    }
  }
  
  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      // Clear all stored data on logout
      await secureStorage.clearAll();
      return const Right(null);
    } on DioException catch (e) {
      // Even if remote logout fails, clear local data
      await secureStorage.clearAll();
      return Left(AppUtils.handleDioError(e));
    } catch (e) {
      await secureStorage.clearAll();
      return Left(AppUtils.handleException(e));
    }
  }
  
  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      // First check if we have cached user data
      final cachedUserData = await secureStorage.getUserData();
      if (cachedUserData != null) {
        final userMap = jsonDecode(cachedUserData);
        return Right(UserModel.fromJson(userMap).toEntity());
      }
      
      // If no cached data, fetch from remote
      final userModel = await remoteDataSource.getCurrentUser();
      
      // Cache the user data
      await secureStorage.saveUserData(jsonEncode(userModel.toJson()));
      
      return Right(userModel.toEntity());
    } on DioException catch (e) {
      return Left(AppUtils.handleDioError(e));
    } catch (e) {
      return Left(AppUtils.handleException(e));
    }
  }
  
  @override
  Future<bool> isAuthenticated() async {
    return await secureStorage.isLoggedIn();
  }
  
  @override
  Future<Either<Failure, AuthResult>> refreshToken() async {
    try {
      final refreshToken = await secureStorage.getRefreshToken();
      if (refreshToken == null) {
        return const Left(AuthFailure(message: 'No refresh token available'));
      }
      
      final result = await remoteDataSource.refreshToken(refreshToken);
      
      // Save new tokens
      await secureStorage.saveAccessToken(result.accessToken);
      await secureStorage.saveRefreshToken(result.refreshToken);
      
      return Right(result.toEntity());
    } on DioException catch (e) {
      return Left(AppUtils.handleDioError(e));
    } catch (e) {
      return Left(AppUtils.handleException(e));
    }
  }
}
