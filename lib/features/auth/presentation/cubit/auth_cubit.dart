import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import 'auth_state.dart';

/// AuthCubit manages the authentication state of the application
/// This follows the BLoC pattern for state management
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  
  AuthCubit({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
  }) : super(AuthInitial());
  
  /// Login with email and password
  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    
    final result = await loginUseCase.call(
      email: email,
      password: password,
    );
    
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (authResult) async {
        // After successful login, get user data
        await _loadCurrentUser();
      },
    );
  }
  
  /// Logout the current user
  Future<void> logout() async {
    emit(AuthLoading());
    
    final result = await logoutUseCase.call();
    
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthUnauthenticated()),
    );
  }
  
  /// Load current user data
  Future<void> _loadCurrentUser() async {
    final result = await getCurrentUserUseCase.call();
    
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(
        userId: user.id,
        email: user.email,
        name: user.name,
      )),
    );
  }
  
  /// Check if user is authenticated and load user data
  Future<void> checkAuthStatus() async {
    emit(AuthLoading());
    await _loadCurrentUser();
  }
  
  /// Reset to unauthenticated state
  void resetAuth() {
    emit(AuthUnauthenticated());
  }
}
