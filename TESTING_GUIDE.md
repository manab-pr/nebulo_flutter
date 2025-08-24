# Nebulo Flutter App - Testing Guide

## 🚀 How to Test the App

The app is currently configured to run in **Mock Mode** to allow testing without a backend server.

### Mock Mode Configuration
- Set in `/lib/commons/config/app_config.dart`
- `useMockData = true` - Uses mock data instead of real API calls
- Provides automatic fallback if real API is unavailable

### Authentication Testing

#### 1. **Registration Flow**
- Open the app → Tap "Register"
- Enter any name (e.g., "John Doe")
- Enter any 10-digit phone number (e.g., "1234567890")
- Tap "Create Account"
- **Use OTP: `123456`** (shown in the demo banner)

#### 2. **Login Flow**  
- Open the app → Enter phone number "1234567890" or "9876543210"
- Tap "Send OTP" 
- **Use OTP: `123456`** (shown in the demo banner)
- Tap "Verify OTP"

### App Features to Test

#### 📱 **Device Management**
- Navigate to "Devices" tab
- View mock devices (MacBook Pro, iPhone 15 Pro)
- Tap "+" to add a new device
- Fill device details and save
- Tap on any device to see details
- Test device removal

#### 📁 **File Management**
- Navigate to "Files" tab  
- View mock files with different types
- Tap "+" to upload files
- Test file picker functionality
- Switch between grid/list views
- Test file search
- Tap files to see actions

#### 📊 **Storage Analytics**
- Navigate to "Storage" tab
- View storage usage charts
- See device-wise storage breakdown
- Check file type analytics
- Test data refresh

#### 🔄 **Transfer Management**
- Navigate to "Transfers" tab
- View active/completed/failed transfers
- See real-time progress simulation
- Test retry functionality

### Demo Data
The app includes realistic mock data for:
- 2 mock user accounts
- 3 devices with various storage levels
- Multiple file types and sizes
- Transfer history with different statuses

### Error Handling
- App gracefully handles connection failures
- Automatic fallback to mock data
- User-friendly error messages
- Loading states and progress indicators

### Switching to Real API
When your backend is ready:
1. Update `baseUrl` in `/lib/commons/config/app_config.dart`
2. Set `useMockData = false`
3. The app will attempt real API calls with fallback to mock

### Running the App

```bash
# Install dependencies
flutter pub get

# Generate code
dart pub run build_runner build

# Run on device/emulator
flutter run

# Build for release
flutter build apk --release
```

### Key Test Scenarios

✅ **Authentication Flow**
- Registration with OTP
- Login with existing credentials  
- Token persistence
- Logout functionality

✅ **Navigation**
- Bottom navigation between tabs
- Modal pages (add device, upload files)
- Back navigation
- Deep linking ready

✅ **Data Management**
- State persistence with Riverpod
- Loading states
- Error handling
- Data refresh

✅ **UI/UX**
- Material Design 3 theming
- Responsive layouts
- Dark mode support (automatic)
- Accessibility features

### Demo Credentials
- **Phone Numbers**: 1234567890, 9876543210
- **OTP**: 123456 (always works in demo mode)
- **Mock API**: Simulates 1-2 second delays for realistic testing

The app is fully functional and ready for integration with your Nebulo backend!