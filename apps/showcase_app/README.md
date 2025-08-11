# Showcase App

This is a Flutter application that demonstrates the modular architecture implemented in this project.

## Features

- **User List Module**: Displays a list of users fetched from an API
- **Counter Module**: A simple counter feature with state management
- **Modular Architecture**: Clean separation of concerns using flutter_modular

## Architecture

The app uses the following packages:
- `app_module`: Main application module with routing and dependency injection
- `core`: Shared utilities, constants, and base classes
- `feature_user_list`: User list feature with Clean Architecture
- `feature_counter`: Counter feature with BLoC state management

## Running the App

1. Make sure you're in the project root directory
2. Run `melos bootstrap` to link all packages
3. Navigate to the showcase app: `cd apps/showcase_app`
4. Run the app: `flutter run`

## Navigation

- `/` - User List Page (default route)
- `/counter` - Counter Page

## Package Management

This project uses Melos for monorepo management. All local package dependencies are managed through `dependency_overrides` in pubspec.yaml files, allowing Melos to handle the linking automatically without explicit path dependencies.
