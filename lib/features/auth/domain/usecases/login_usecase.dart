import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';

/// Use case for user login
/// Encapsulates the business logic for authenticating a user
class LoginUseCase {
  final AuthRepository repository;
  
  LoginUseCase(this.repository);
  
  /// Execute login with email and password
  /// Returns Either a Failure or AuthResult
  Future<Either<Failure, AuthResult>> call({
    required String email,
    required String password,
  }) async {
    // You can add validation logic here before calling repository
    if (email.isEmpty) {
      return const Left(AuthFailure(message: 'Email cannot be empty'));
    }
    
    if (password.isEmpty) {
      return const Left(AuthFailure(message: 'Password cannot be empty'));
    }
    
    // Email format validation could be added here
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return const Left(AuthFailure(message: 'Invalid email format'));
    }
    
    return await repository.login(email: email, password: password);
  }
}
