import 'package:equatable/equatable.dart';

/// Abstract class for all failures in the application
/// This follows the Failure pattern from Clean Architecture
abstract class Failure extends Equatable {
  final String message;
  
  const Failure({required this.message});
  
  @override
  List<Object> get props => [message];
}

/// Server-related failures
class ServerFailure extends Failure {
  const ServerFailure({required super.message});
}

/// Cache-related failures
class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure({required super.message});
}

/// Authentication-related failures
class AuthFailure extends Failure {
  const AuthFailure({required super.message});
}

/// General failures
class GeneralFailure extends Failure {
  const GeneralFailure({required super.message});
}
