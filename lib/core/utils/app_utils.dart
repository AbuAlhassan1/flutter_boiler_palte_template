import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../errors/failures.dart';
import '../constants/app_constants.dart';

/// Utility functions for the application
class AppUtils {
  /// Handle DioError and convert to appropriate Failure
  static Failure handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(message: AppConstants.networkErrorMessage);
      
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.data['message'] ?? AppConstants.serverErrorMessage;
        
        if (statusCode == 401) {
          return AuthFailure(message: message);
        } else if (statusCode != null && statusCode >= 500) {
          return ServerFailure(message: message);
        } else {
          return ServerFailure(message: message);
        }
      
      case DioExceptionType.cancel:
        return const GeneralFailure(message: 'Request was cancelled');
      
      case DioExceptionType.connectionError:
        return const NetworkFailure(message: AppConstants.networkErrorMessage);
      
      case DioExceptionType.badCertificate:
        return const NetworkFailure(message: 'Bad certificate');
      
      case DioExceptionType.unknown:
        return const GeneralFailure(message: AppConstants.generalErrorMessage);
    }
  }
  
  /// Validate email format
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
  
  /// Validate password strength (minimum 6 characters)
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }
  
  /// Handle generic exceptions
  static Failure handleException(Object exception) {
    if (exception is DioException) {
      return handleDioError(exception);
    }
    return GeneralFailure(message: exception.toString());
  }
  
  /// Create a success result
  static Either<Failure, T> success<T>(T data) {
    return Right(data);
  }
  
  /// Create a failure result
  static Either<Failure, T> failure<T>(Failure failure) {
    return Left(failure);
  }
}
