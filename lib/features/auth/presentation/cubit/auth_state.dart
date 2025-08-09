import 'package:equatable/equatable.dart';

/// Authentication states
abstract class AuthState extends Equatable {
  const AuthState();
  
  @override
  List<Object?> get props => [];
}

/// Initial state
class AuthInitial extends AuthState {}

/// Loading state
class AuthLoading extends AuthState {}

/// Authenticated state - user is logged in
class AuthAuthenticated extends AuthState {
  final String userId;
  final String email;
  final String? name;
  
  const AuthAuthenticated({
    required this.userId,
    required this.email,
    this.name,
  });
  
  @override
  List<Object?> get props => [userId, email, name];
}

/// Unauthenticated state - user is not logged in
class AuthUnauthenticated extends AuthState {}

/// Error state
class AuthError extends AuthState {
  final String message;
  
  const AuthError(this.message);
  
  @override
  List<Object> get props => [message];
}
