import 'package:equatable/equatable.dart';

/// User entity - represents a user in the domain layer
/// This is the core business object independent of external frameworks
class User extends Equatable {
  final String id;
  final String email;
  final String? name;
  final String? profileImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  
  const User({
    required this.id,
    required this.email,
    this.name,
    this.profileImage,
    this.createdAt,
    this.updatedAt,
  });
  
  @override
  List<Object?> get props => [
    id, 
    email, 
    name, 
    profileImage, 
    createdAt, 
    updatedAt,
  ];
  
  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name)';
  }
}
