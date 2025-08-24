class AppConstants {
  static const String appName = 'Nebulo';
  static const String appTagline = 'Your Distributed Storage Network';
  
  // Storage units
  static const int bytesInKB = 1024;
  static const int bytesInMB = 1024 * 1024;
  static const int bytesInGB = 1024 * 1024 * 1024;
  static const int bytesInTB = 1024 * 1024 * 1024 * 1024;
  
  // Device types
  static const String deviceTypeLaptop = 'laptop';
  static const String deviceTypeMobile = 'mobile';
  static const String deviceTypeDesktop = 'desktop';
  static const String deviceTypeTablet = 'tablet';
  
  // File types
  static const List<String> imageExtensions = ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp'];
  static const List<String> videoExtensions = ['.mp4', '.avi', '.mkv', '.mov', '.wmv', '.flv'];
  static const List<String> audioExtensions = ['.mp3', '.wav', '.flac', '.aac', '.ogg'];
  static const List<String> documentExtensions = ['.pdf', '.doc', '.docx', '.txt', '.rtf'];
  
  // Transfer status
  static const String transferStatusPending = 'pending';
  static const String transferStatusInProgress = 'in_progress';
  static const String transferStatusCompleted = 'completed';
  static const String transferStatusFailed = 'failed';
  
  // Device status
  static const String deviceStatusOnline = 'online';
  static const String deviceStatusOffline = 'offline';
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 8.0;
  
  // Animation durations
  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration mediumDuration = Duration(milliseconds: 300);
  static const Duration longDuration = Duration(milliseconds: 500);
}