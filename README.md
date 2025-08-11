# Multi Modular Module

A Flutter module project with clean architecture and modular design, ready for integration into Android native applications.

## Project Architecture

This project follows a modular architecture with clear separation of concerns:

```
packages/
├── app/                 # Main app configuration, routing, and dependency injection
├── core/               # Shared utilities, network client, error handling
└── features/
    ├── home_feature/   # Home screen with item list functionality
    ├── details_feature/ # Item details screen
    └── settings_feature/ # User settings and preferences
```

### Key Features

- **Clean Architecture**: Domain, Data, and Presentation layers
- **State Management**: BLoC pattern with flutter_bloc
- **Dependency Injection**: GetIt with Injectable
- **Navigation**: GoRouter for declarative routing
- **Network**: Dio for HTTP requests
- **Error Handling**: Comprehensive error handling with Either pattern
- **Modular Design**: Feature-based package organization

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio (for Android development)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd multi_modular_module
   ```

2. Get dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Exporting for Android Native Integration

This Flutter module can be easily integrated into existing Android native applications.

### Quick Export

Use the provided build scripts to create a distribution package:

**Windows:**
```bash
build_android_module.bat
```

**macOS/Linux:**
```bash
chmod +x build_android_module.sh
./build_android_module.sh
```

### Manual Export

1. Build the Android AAR:
   ```bash
   flutter build aar
   ```

2. The build artifacts will be available in `build/host/outputs/repo`

### Integration Guide

For detailed integration instructions, see [ANDROID_INTEGRATION.md](ANDROID_INTEGRATION.md)

## Project Structure

### Core Package
- **Network**: HTTP client with Dio
- **Error Handling**: Custom exceptions and failures
- **Use Cases**: Base classes for business logic
- **Constants**: App-wide constants
- **Utils**: Utility functions and type definitions

### Feature Packages

Each feature package contains:
- **Domain Layer**: Entities, repositories, and use cases
- **Data Layer**: Models, data sources, and repository implementations
- **Presentation Layer**: BLoC, pages, and widgets
- **Dependency Injection**: Feature-specific service registration

### App Package
- **Router**: Navigation configuration with GoRouter
- **Widgets**: Common UI components
- **Dependency Injection**: Main app service registration

## Development

### Adding New Features

1. Create a new package in `packages/features/`
2. Follow the established architecture pattern
3. Add the package to the main `pubspec.yaml`
4. Register dependencies in the app's injection container

### Code Generation

Run code generation for dependency injection:
```bash
flutter packages pub run build_runner build
```

### Testing

Run tests for all packages:
```bash
flutter test
```

## Documentation

- [Android Integration Guide](ANDROID_INTEGRATION.md) - Detailed steps for Android native integration
- [Flutter Documentation](https://flutter.dev/) - Official Flutter documentation
- [Add-to-App Documentation](https://flutter.dev/to/add-to-app) - Flutter module integration guide

## License

This project is licensed under the MIT License - see the LICENSE file for details.
