# Clean Architecture Components Explanation

This document explains the role of each component in the Clean Architecture implementation.

## 🏗️ Clean Architecture Overview

Clean Architecture separates the application into three main layers, each with distinct responsibilities:

### 1. Domain Layer (Business Logic)
**Location**: `lib/features/*/domain/`

This is the core of the application containing business rules and entities. It's independent of external frameworks.

#### Entities (`entities/`)
- **Purpose**: Core business objects that represent the fundamental concepts of your domain
- **Example**: `User`, `AuthResult`
- **Rules**: 
  - Contains only business logic and validation
  - No dependencies on external frameworks
  - Immutable objects using Equatable for value equality

```dart
class User extends Equatable {
  final String id;
  final String email;
  final String? name;
  // Business logic methods can go here
}
```

#### Repositories (`repositories/`)
- **Purpose**: Abstract interfaces that define how data should be accessed
- **Example**: `AuthRepository`
- **Rules**:
  - Define contracts for data access
  - Return Either<Failure, Success> for error handling
  - Independent of data sources

```dart
abstract class AuthRepository {
  Future<Either<Failure, AuthResult>> login({
    required String email,
    required String password,
  });
}
```

#### Use Cases (`usecases/`)
- **Purpose**: Encapsulate specific business operations
- **Example**: `LoginUseCase`, `LogoutUseCase`
- **Rules**:
  - Single responsibility (one use case = one business operation)
  - Contain business validation logic
  - Coordinate with repositories

```dart
class LoginUseCase {
  final AuthRepository repository;
  
  Future<Either<Failure, AuthResult>> call({
    required String email,
    required String password,
  }) async {
    // Business validation
    if (email.isEmpty) {
      return Left(AuthFailure(message: 'Email cannot be empty'));
    }
    
    return await repository.login(email: email, password: password);
  }
}
```

### 2. Data Layer (Data Access)
**Location**: `lib/features/*/data/`

Handles data retrieval from various sources (API, database, cache).

#### Models (`models/`)
- **Purpose**: Data transfer objects with serialization capabilities
- **Example**: `UserModel`, `AuthResultModel`
- **Rules**:
  - Extend domain entities
  - Include JSON serialization
  - Convert between domain entities and data models

```dart
@JsonSerializable()
class UserModel extends User {
  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
  
  User toEntity() => User(id: id, email: email, name: name);
}
```

#### Data Sources (`datasources/`)
- **Purpose**: Handle specific data retrieval mechanisms
- **Example**: `AuthRemoteDataSource` (API calls), `AuthLocalDataSource` (local storage)
- **Rules**:
  - Focus on one type of data source
  - Throw exceptions for error cases
  - Return models, not entities

```dart
abstract class AuthRemoteDataSource {
  Future<AuthResultModel> login({required String email, required String password});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  Future<AuthResultModel> login(...) async {
    final response = await dioClient.dio.post('/login', data: {...});
    return AuthResultModel.fromJson(response.data);
  }
}
```

#### Repository Implementations (`repositories/`)
- **Purpose**: Concrete implementations of domain repository interfaces
- **Example**: `AuthRepositoryImpl`
- **Rules**:
  - Coordinate between data sources
  - Convert exceptions to Failures
  - Convert models to entities

```dart
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SecureStorageService secureStorage;
  
  Future<Either<Failure, AuthResult>> login(...) async {
    try {
      final result = await remoteDataSource.login(...);
      await secureStorage.saveTokens(result);
      return Right(result.toEntity());
    } on DioException catch (e) {
      return Left(AppUtils.handleDioError(e));
    }
  }
}
```

### 3. Presentation Layer (UI)
**Location**: `lib/features/*/presentation/`

Handles user interface and user interactions.

#### Cubit/State (`cubit/`)
- **Purpose**: Manage UI state and coordinate business operations
- **Example**: `AuthCubit`, `SplashCubit`
- **Rules**:
  - Call use cases, not repositories directly
  - Emit states for UI updates
  - Handle loading, success, and error states

```dart
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  
  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    
    final result = await loginUseCase.call(email: email, password: password);
    
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (authResult) => emit(AuthAuthenticated()),
    );
  }
}
```

#### Pages (`pages/`)
- **Purpose**: Complete screen implementations
- **Example**: `LoginPage`, `HomePage`
- **Rules**:
  - Provide Cubit/BLoC to children
  - Listen to state changes
  - Navigate based on state

#### Widgets (`widgets/`)
- **Purpose**: Reusable UI components
- **Example**: Custom buttons, form fields, cards
- **Rules**:
  - Stateless when possible
  - Single responsibility
  - Configurable through parameters

## 🔄 Data Flow

1. **User Interaction**: User taps login button
2. **Presentation**: LoginPage calls AuthCubit.login()
3. **Cubit**: AuthCubit calls LoginUseCase.call()
4. **Use Case**: Validates input, calls AuthRepository.login()
5. **Repository**: AuthRepositoryImpl calls AuthRemoteDataSource.login()
6. **Data Source**: Makes HTTP request, returns AuthResultModel
7. **Repository**: Converts model to entity, stores tokens
8. **Use Case**: Returns Either<Failure, AuthResult>
9. **Cubit**: Emits appropriate state (success/error)
10. **UI**: Reacts to state change (navigate/show error)

## 🎯 Benefits of This Architecture

1. **Separation of Concerns**: Each layer has a single responsibility
2. **Testability**: Easy to unit test each layer in isolation
3. **Maintainability**: Changes in one layer don't affect others
4. **Scalability**: Easy to add new features following the same pattern
5. **Flexibility**: Easy to swap implementations (e.g., API to local database)

## 📁 Core Components

### Service Locator (`core/dependency_injection/`)
- **Purpose**: Manages dependency injection using GetIt
- **Responsibility**: Register and provide instances of all dependencies

### Router (`core/router/`)
- **Purpose**: Handles navigation using GoRouter
- **Responsibility**: Define routes and navigation logic

### Network (`core/network/`)
- **Purpose**: HTTP client configuration
- **Responsibility**: Dio setup with interceptors for auth and error handling

### Storage (`core/storage/`)
- **Purpose**: Secure local storage
- **Responsibility**: Encrypt and store sensitive data like tokens

### Errors (`core/errors/`)
- **Purpose**: Centralized error handling
- **Responsibility**: Define failure types and error conversion

## 🚀 Adding New Features

To add a new feature (e.g., "Profile"):

1. Create feature folder: `lib/features/profile/`
2. Add domain layer:
   - Entity: `ProfileEntity`
   - Repository interface: `ProfileRepository`
   - Use cases: `GetProfileUseCase`, `UpdateProfileUseCase`
3. Add data layer:
   - Model: `ProfileModel`
   - Data source: `ProfileRemoteDataSource`
   - Repository implementation: `ProfileRepositoryImpl`
4. Add presentation layer:
   - Cubit: `ProfileCubit` with states
   - Page: `ProfilePage`
   - Widgets: Profile-specific widgets
5. Register dependencies in service locator
6. Add routes to router

This architecture ensures consistency and maintainability as your app grows!
