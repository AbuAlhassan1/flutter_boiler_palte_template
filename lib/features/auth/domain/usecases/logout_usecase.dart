import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

/// Use case for user logout
/// Encapsulates the business logic for logging out a user
class LogoutUseCase {
  final AuthRepository repository;
  
  LogoutUseCase(this.repository);
  
  /// Execute logout
  /// Returns Either a Failure or void on success
  Future<Either<Failure, void>> call() async {
    return await repository.logout();
  }
}
