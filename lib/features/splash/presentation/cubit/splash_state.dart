import 'package:equatable/equatable.dart';

/// Splash screen states
abstract class SplashState extends Equatable {
  const SplashState();
  
  @override
  List<Object> get props => [];
}

/// Initial state
class SplashInitial extends SplashState {}

/// Loading state - checking authentication
class SplashLoading extends SplashState {}

/// User is authenticated - navigate to home
class SplashAuthenticated extends SplashState {}

/// User is not authenticated - navigate to login
class SplashUnauthenticated extends SplashState {}
