# Flutter Boilerplate Template

A complete Flutter boilerplate template built with Clean Architecture, JWT authentication, and modern development practices.

## 🏗️ Architecture

This project follows **Clean Architecture** principles, separating the code into three main layers:

### 📁 Project Structure

```
lib/
├── core/                           # Core functionality (shared across features)
│   ├── constants/                  # App-wide constants
│   ├── dependency_injection/       # Service locator setup
│   ├── errors/                     # Error handling and failures
│   ├── network/                    # HTTP client configuration
│   ├── router/                     # Navigation and routing
│   ├── storage/                    # Secure storage service
│   └── utils/                      # Utility functions
│
├── features/                       # Feature modules
│   ├── auth/                       # Authentication feature
│   │   ├── data/                   # Data layer
│   │   │   ├── datasources/        # Remote/local data sources
│   │   │   ├── models/             # Data models with JSON serialization
│   │   │   └── repositories/       # Repository implementations
│   │   ├── domain/                 # Domain layer (business logic)
│   │   │   ├── entities/           # Domain entities
│   │   │   ├── repositories/       # Repository interfaces
│   │   │   └── usecases/           # Business use cases
│   │   └── presentation/           # Presentation layer
│   │       ├── cubit/              # State management (Cubit)
│   │       ├── pages/              # UI screens
│   │       └── widgets/            # Reusable widgets
│   │
│   ├── splash/                     # Splash screen feature
│   └── home/                       # Home screen feature
│
└── main.dart                       # App entry point
```

## 🚀 Features

- **Clean Architecture**: Well-structured, maintainable, and testable code
- **JWT Authentication**: Secure token-based authentication with refresh tokens
- **State Management**: BLoC Cubit pattern for predictable state management
- **Dependency Injection**: GetIt service locator for dependency management
- **Navigation**: GoRouter for declarative routing
- **HTTP Client**: Dio with interceptors for API calls
- **Secure Storage**: Encrypted local storage for sensitive data
- **Internationalization**: Easy Localization for multi-language support
- **Error Handling**: Comprehensive error handling with Either types

## 📱 Screens

1. **Splash Screen**: Checks authentication status and navigates accordingly
2. **Login Screen**: User authentication with email/password
3. **Home Screen**: Main app screen with user information and features

## 🔧 Setup and Installation

### Prerequisites
- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio / VS Code

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_boiler_palte_template
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate JSON serialization files**
   ```bash
   dart run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🔐 Authentication Flow

The app implements a complete JWT authentication system:

1. **Login**: User enters credentials → API call → Store tokens securely
2. **Token Management**: Automatic token refresh using interceptors
3. **Logout**: Clear all stored tokens and user data
4. **Auto-login**: Check stored tokens on app launch

### Authentication Components:

- **User Entity**: Core business object representing a user
- **AuthResult Entity**: Contains tokens and authentication data
- **AuthRepository**: Interface defining authentication operations
- **Use Cases**: Login, Logout, GetCurrentUser, CheckAuthStatus
- **AuthCubit**: Manages authentication state
- **Secure Storage**: Encrypted storage for tokens and user data

## 🛠️ Key Technologies

- **Flutter**: UI framework
- **Dart**: Programming language
- **BLoC Cubit**: State management
- **GetIt**: Dependency injection
- **GoRouter**: Navigation
- **Dio**: HTTP client
- **Flutter Secure Storage**: Encrypted storage
- **Easy Localization**: Internationalization
- **JSON Annotation**: Serialization
- **Dartz**: Functional programming (Either types)
- **Equatable**: Value equality

## 📦 Dependencies

### Core Dependencies
```yaml
flutter_bloc: ^8.1.5          # State management
get_it: ^7.7.0                # Dependency injection
go_router: ^14.2.7            # Navigation
dio: ^5.4.3+1                 # HTTP client
flutter_secure_storage: ^9.2.2 # Secure storage
easy_localization: ^3.0.7     # Internationalization
json_annotation: ^4.9.0       # JSON serialization
equatable: ^2.0.5             # Value equality
dartz: ^0.10.1                # Functional programming
```

### Dev Dependencies
```yaml
build_runner: ^2.4.9          # Code generation
json_serializable: ^6.8.0     # JSON serialization generator
flutter_lints: ^5.0.0         # Linting rules
```

## 🌐 Internationalization

The app supports multiple languages using Easy Localization:

- **English** (en-US) - Default
- **Arabic** (ar-SA) - Example

Language files are located in `assets/lang/`:
- `en.json` - English translations
- `ar.json` - Arabic translations

### Adding a New Language

1. Create a new JSON file in `assets/lang/` (e.g., `fr.json`)
2. Add translations for all keys
3. Update `main.dart` to include the new locale

## 🔧 Configuration

### API Configuration

Update `lib/core/constants/app_constants.dart`:

```dart
static const String baseUrl = 'https://your-api-url.com/api/';
```

### Route Configuration

Routes are defined in `lib/core/router/app_router.dart`:

- `/splash` - Splash screen
- `/login` - Login screen  
- `/home` - Home screen

## 🧪 Clean Architecture Layers

### 1. Presentation Layer
- **Widgets**: UI components and screens
- **Cubit**: State management and business logic coordination
- **Pages**: Complete screen implementations

### 2. Domain Layer
- **Entities**: Core business objects
- **Repositories**: Abstract interfaces for data access
- **Use Cases**: Specific business operations

### 3. Data Layer
- **Models**: Data transfer objects with JSON serialization
- **Data Sources**: Remote API and local storage implementations
- **Repository Implementations**: Concrete implementations of domain repositories

## 🔄 State Management

The app uses BLoC Cubit pattern:

- **AuthCubit**: Manages authentication state
- **SplashCubit**: Handles splash screen logic
- **States**: Immutable state classes using Equatable

## 🛡️ Error Handling

Comprehensive error handling using the Either pattern:

- **Failures**: Abstract failure classes for different error types
- **Either**: Functional programming for success/failure handling
- **Exception Mapping**: Convert exceptions to appropriate failures

## 📱 Responsive Design

The UI is built with responsive design principles:

- Adaptive layouts for different screen sizes
- Material Design 3 components
- Dark theme support
- Platform-specific optimizations

## 🔄 Data Flow

1. **UI Layer**: User interaction triggers Cubit methods
2. **Cubit**: Calls appropriate use cases
3. **Use Cases**: Execute business logic and call repositories
4. **Repositories**: Coordinate between data sources
5. **Data Sources**: Make API calls or access local storage
6. **Response**: Data flows back through the layers

## 🚀 Getting Started

1. Replace the API base URL in `app_constants.dart`
2. Implement your specific API endpoints
3. Customize the UI themes and styling
4. Add your application logic and features
5. Test on multiple devices and platforms

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📧 Support

For questions or support, please create an issue in the repository.

---

**Happy Coding! 🎉**
