import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Use case for getting current user data
/// Encapsulates the business logic for retrieving current user information
class GetCurrentUserUseCase {
  final AuthRepository repository;
  
  GetCurrentUserUseCase(this.repository);
  
  /// Execute get current user
  /// Returns Either a Failure or User data
  Future<Either<Failure, User>> call() async {
    return await repository.getCurrentUser();
  }
}
