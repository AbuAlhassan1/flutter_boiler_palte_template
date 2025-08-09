import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/check_auth_status_usecase.dart';
import 'splash_state.dart';

/// SplashCubit manages the splash screen state
/// Checks authentication status and determines navigation
class SplashCubit extends Cubit<SplashState> {
  final CheckAuthStatusUseCase checkAuthStatusUseCase;
  
  SplashCubit({required this.checkAuthStatusUseCase}) : super(SplashInitial());
  
  /// Check authentication status
  Future<void> checkAuthStatus() async {
    emit(SplashLoading());
    
    // Add a small delay for better UX
    await Future.delayed(const Duration(seconds: 2));
    
    final isAuthenticated = await checkAuthStatusUseCase.call();
    
    if (isAuthenticated) {
      emit(SplashAuthenticated());
    } else {
      emit(SplashUnauthenticated());
    }
  }
}
