import '../../../auth/domain/repositories/auth_repository.dart';

/// Use case for checking authentication status
/// This is used by the splash screen to determine where to navigate
class CheckAuthStatusUseCase {
  final AuthRepository repository;
  
  CheckAuthStatusUseCase(this.repository);
  
  /// Check if user is authenticated
  /// Returns true if user has valid token, false otherwise
  Future<bool> call() async {
    return await repository.isAuthenticated();
  }
}
