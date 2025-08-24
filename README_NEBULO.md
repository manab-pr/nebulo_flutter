# Nebulo - Distributed Storage System

Nebulo is a Flutter mobile application for managing a distributed storage system where users can turn their devices into a decentralized cloud storage network.

## Features

### Core Modules

#### 1. Authentication Module (`/lib/pages/auth/`)
- **Phone-based OTP Authentication**: Secure registration and login using phone numbers
- **User Profile Management**: Store and manage user information
- **JWT Token Management**: Secure token storage and automatic refresh

**Key Features:**
- Phone number registration with OTP verification
- Secure login flow with OTP
- Automatic authentication state management using Riverpod
- Token persistence and validation

#### 2. Device Management Module (`/lib/pages/devices/`)
- **Device Registration**: Add laptops, mobiles, desktops, and tablets to the network
- **Heartbeat Monitoring**: Track device health and connectivity
- **Storage Tracking**: Monitor storage capacity and usage per device

**Key Features:**
- Add devices with IP address, storage capacity, and device type
- Real-time device status monitoring (online/offline)
- Storage usage visualization with progress bars
- Device removal and management

#### 3. File Management Module (`/lib/pages/files/`)
- **File Upload**: Upload files to the distributed network
- **File Organization**: Browse and search files across devices
- **File Operations**: Download, share, and delete files

**Key Features:**
- Multi-file upload with progress tracking
- File type detection and categorization
- Grid and list view modes
- File search functionality
- File metadata display

#### 4. Storage Analytics Module (`/lib/pages/storage/`)
- **Storage Dashboard**: Comprehensive view of storage usage across all devices
- **Usage Analytics**: Track storage trends and patterns
- **Device Breakdown**: Per-device storage analysis

**Key Features:**
- Interactive storage ring charts
- Storage usage by file type
- Device-specific storage breakdowns
- Historical usage trends

#### 5. Transfer Management Module (`/lib/pages/transfers/`)
- **Transfer Monitoring**: Track file transfers between devices
- **Transfer History**: View completed and failed transfers
- **Retry Mechanism**: Retry failed transfers

**Key Features:**
- Real-time transfer progress tracking
- Transfer status categorization (Active, Completed, Failed)
- Estimated time remaining for active transfers
- Transfer retry functionality

## Architecture

### State Management
- **Riverpod**: Used for state management across the application
- **Providers**: Centralized state management for each module
- **Notifiers**: Handle business logic and state updates

### Navigation
- **GoRouter**: Declarative routing with type-safe navigation
- **Bottom Navigation**: Main app navigation with 4 tabs
- **Modal Routes**: Overlay screens for specific actions

### Data Layer
- **Repository Pattern**: Clean separation of data sources and business logic
- **Freezed Models**: Immutable data classes with code generation
- **HTTP Client**: Dio-based networking with interceptors

### Project Structure
```
lib/
├── commons/              # Shared utilities and constants
│   ├── constants/        # App constants, colors, endpoints
│   ├── theme/           # App theming
│   ├── data/            # Common data models
│   ├── services/        # Network and other services
│   └── utils/           # Utility functions
├── pages/               # Feature modules
│   ├── auth/            # Authentication module
│   ├── devices/         # Device management
│   ├── files/           # File management
│   ├── storage/         # Storage analytics
│   └── transfers/       # Transfer management
├── routes/              # Navigation configuration
└── main.dart           # App entry point
```

## API Integration

The app is designed to integrate with the Nebulo backend API with the following endpoints:

### Authentication
- `POST /api/v1/auth/register` - User registration
- `POST /api/v1/auth/login` - Request OTP for login
- `POST /api/v1/auth/verify-otp` - Verify OTP and get JWT token
- `GET /api/v1/users/profile` - Get user profile

### Device Management
- `POST /api/v1/devices/register` - Register new device
- `POST /api/v1/devices/heartbeat` - Device heartbeat
- `GET /api/v1/devices` - List user devices
- `DELETE /api/v1/devices/{id}` - Remove device

### File Management
- `POST /api/v1/files/store` - Upload file
- `GET /api/v1/files` - List user files
- `GET /api/v1/files/{id}` - Get file metadata
- `DELETE /api/v1/files/{id}` - Delete file
- `GET /api/v1/files/search` - Search files

### Storage Analytics
- `GET /api/v1/storage/summary` - Get storage summary
- `GET /api/v1/storage/device/{id}` - Get device storage info

### Transfers
- `GET /api/v1/transfers/pending/{device_id}` - Get pending transfers
- `POST /api/v1/transfers/complete` - Mark transfer complete

## Dependencies

### Core
- `flutter`: ^3.5.3
- `flutter_riverpod`: ^2.5.1
- `go_router`: ^14.2.7

### Networking
- `dio`: ^5.4.3+1
- `pretty_dio_logger`: ^1.4.0

### UI Components
- `pin_code_fields`: ^8.0.1
- `flutter_svg`: ^2.0.10+1

### File Handling
- `file_picker`: ^8.0.6
- `image_picker`: ^1.1.2
- `path_provider`: ^2.1.3

### Storage
- `shared_preferences`: ^2.2.3

### Code Generation
- `freezed`: ^2.5.7
- `json_annotation`: ^4.9.0
- `build_runner`: ^2.4.12

## Getting Started

1. **Prerequisites**
   - Flutter SDK (^3.5.3)
   - Dart SDK
   - Android Studio / VS Code with Flutter extensions

2. **Installation**
   ```bash
   git clone <repository-url>
   cd nebulo_flutter
   flutter pub get
   dart pub run build_runner build
   ```

3. **Running the App**
   ```bash
   flutter run
   ```

4. **Building for Production**
   ```bash
   flutter build apk --release
   flutter build ios --release
   ```

## Configuration

### API Base URL
Update the base URL in `/lib/commons/constants/api_endpoints.dart`:
```dart
static const String baseUrl = 'https://your-api-server.com';
```

### App Constants
Modify app-wide constants in `/lib/commons/constants/app_constants.dart`

### Theming
Customize the app theme in `/lib/commons/theme/app_theme.dart`

## Development

### Code Generation
Run this command when you modify Freezed models:
```bash
dart pub run build_runner build --delete-conflicting-outputs
```

### Analysis
Check code quality:
```bash
flutter analyze
```

### Testing
Run tests:
```bash
flutter test
```

## Features Implementation Status

✅ **Completed:**
- Authentication flow (Login, Register, OTP)
- Device management with mock data
- File management UI with upload functionality
- Storage analytics dashboard
- Transfer management interface
- Navigation and routing
- State management setup

🔄 **Partially Implemented:**
- API integration (structure ready, needs real endpoints)
- Data persistence
- File operations (download, share)

⏳ **Planned:**
- Real-time synchronization
- Offline support
- Push notifications
- Advanced search filters
- File encryption
- Backup and restore

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and analysis
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.