import 'dart:io' show Platform;

class ApiEndpoints {
  // Dynamic base URL based on platform
  static String get baseUrl {
    if (Platform.isAndroid) {
      // Android emulator uses 10.0.2.2 to access host machine's localhost
      return 'http://10.0.2.2:8080';
    } else {
      // iOS simulator and other platforms can use localhost
      return 'http://localhost:8080';
    }
  }
  
  // Alternative URLs for debugging (uncomment to use)
  // static const String baseUrl = 'http://localhost:8080'; // For iOS/Web
  // static const String baseUrl = 'http://10.0.2.2:8080';  // For Android emulator
  // static const String baseUrl = 'http://YOUR_IP_ADDRESS:8080'; // For physical devices
  
  // Authentication endpoints
  static const String register = '/api/v1/auth/register';
  static const String login = '/api/v1/auth/login';
  static const String verifyOtp = '/api/v1/auth/verify-otp';
  static const String userProfile = '/api/v1/users/profile';
  
  // Device management endpoints
  static const String registerDevice = '/api/v1/devices/register';
  static const String deviceHeartbeat = '/api/v1/devices/heartbeat';
  static const String listDevices = '/api/v1/devices';
  static String deleteDevice(String deviceId) => '/api/v1/devices/$deviceId';
  
  // File management endpoints
  static const String storeFile = '/api/v1/files/store';
  static const String listFiles = '/api/v1/files';
  static String getFileMetadata(String fileId) => '/api/v1/files/$fileId';
  static String deleteFile(String fileId) => '/api/v1/files/$fileId';
  static String getFileLocation(String fileId) => '/api/v1/files/location/$fileId';
  static const String searchFiles = '/api/v1/files/search';
  
  // Storage analytics endpoints
  static const String storageSummary = '/api/v1/storage/summary';
  static String deviceStorageInfo(String deviceId) => '/api/v1/storage/device/$deviceId';
  
  // Transfer management endpoints
  static String getPendingTransfers(String deviceId) => '/api/v1/transfers/pending/$deviceId';
  static const String completeTransfer = '/api/v1/transfers/complete';
  
  // Health check
  static const String healthCheck = '/health';
}