import 'package:equatable/equatable.dart';

/// Authentication result entity
/// Contains the user data and tokens returned after successful authentication
class AuthResult extends Equatable {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;
  
  const AuthResult({
    required this.accessToken,
    required this.refreshToken,
    this.tokenType = 'Bearer',
    required this.expiresIn,
  });
  
  @override
  List<Object?> get props => [
    accessToken, 
    refreshToken, 
    tokenType, 
    expiresIn,
  ];
}
