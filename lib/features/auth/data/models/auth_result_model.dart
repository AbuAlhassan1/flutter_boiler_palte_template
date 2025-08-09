import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/auth_result.dart';

part 'auth_result_model.g.dart';

/// AuthResult model for data layer
/// Extends the domain AuthResult entity and adds JSON serialization capabilities
@JsonSerializable()
class AuthResultModel extends AuthResult {
  const AuthResultModel({
    required super.accessToken,
    required super.refreshToken,
    super.tokenType = 'Bearer',
    required super.expiresIn,
  });
  
  /// Create AuthResultModel from JSON
  factory AuthResultModel.fromJson(Map<String, dynamic> json) => _$AuthResultModelFromJson(json);
  
  /// Convert AuthResultModel to JSON
  Map<String, dynamic> toJson() => _$AuthResultModelToJson(this);
  
  /// Convert AuthResultModel to domain AuthResult entity
  AuthResult toEntity() {
    return AuthResult(
      accessToken: accessToken,
      refreshToken: refreshToken,
      tokenType: tokenType,
      expiresIn: expiresIn,
    );
  }
  
  /// Create AuthResultModel from domain AuthResult entity
  factory AuthResultModel.fromEntity(AuthResult authResult) {
    return AuthResultModel(
      accessToken: authResult.accessToken,
      refreshToken: authResult.refreshToken,
      tokenType: authResult.tokenType,
      expiresIn: authResult.expiresIn,
    );
  }
}
