import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user.dart';
import '../entities/auth_result.dart';

/// Authentication repository interface
/// This defines the contract for authentication operations in the domain layer
/// The actual implementation will be in the data layer
abstract class AuthRepository {
  /// Login with email and password
  /// Returns Either a Failure or AuthResult on success
  Future<Either<Failure, AuthResult>> login({
    required String email,
    required String password,
  });
  
  /// Logout the current user
  /// Returns Either a Failure or void on success
  Future<Either<Failure, void>> logout();
  
  /// Get current user data
  /// Returns Either a Failure or User on success
  Future<Either<Failure, User>> getCurrentUser();
  
  /// Check if user is currently authenticated
  /// Returns true if user has valid token, false otherwise
  Future<bool> isAuthenticated();
  
  /// Refresh authentication token
  /// Returns Either a Failure or AuthResult on success
  Future<Either<Failure, AuthResult>> refreshToken();
}
