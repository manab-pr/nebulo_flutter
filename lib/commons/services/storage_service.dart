import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';

class StorageService {
  static StorageService? _instance;
  late DeviceInfoPlugin _deviceInfo;

  StorageService._internal() {
    _deviceInfo = DeviceInfoPlugin();
  }

  static StorageService get instance {
    _instance ??= StorageService._internal();
    return _instance!;
  }

  Future<StorageInfo?> getStorageInfo() async {
    try {
      // Request storage permissions first
      if (!await _requestStoragePermissions()) {
        throw Exception('Storage permission denied');
      }

      if (Platform.isAndroid) {
        return await _getAndroidStorageInfo();
      } else if (Platform.isIOS) {
        return await _getIosStorageInfo();
      } else if (Platform.isMacOS) {
        return await _getMacosStorageInfo();
      } else if (Platform.isWindows) {
        return await _getWindowsStorageInfo();
      } else if (Platform.isLinux) {
        return await _getLinuxStorageInfo();
      }
      
      throw Exception('Unsupported platform');
    } catch (e) {
      throw Exception('Failed to get storage info: $e');
    }
  }

  Future<bool> _requestStoragePermissions() async {
    if (Platform.isAndroid) {
      // Check if we're on Android 13+ (API 33+)
      final androidInfo = await _deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        // Android 13+ uses scoped storage, request media permissions
        final photos = await Permission.photos.request();
        final videos = await Permission.videos.request();
        final audio = await Permission.audio.request();
        return photos.isGranted && videos.isGranted && audio.isGranted;
      } else {
        // Below Android 13, request storage permission
        final storage = await Permission.storage.request();
        return storage.isGranted;
      }
    } else if (Platform.isIOS) {
      // iOS uses photo library permissions for media access
      final photos = await Permission.photos.request();
      return photos.isGranted;
    } else {
      // Desktop platforms don't require explicit permissions
      return true;
    }
  }

  Future<StorageInfo> _getAndroidStorageInfo() async {
    final androidInfo = await _deviceInfo.androidInfo;
    final externalDir = await getExternalStorageDirectory();
    
    if (externalDir != null) {
      // Note: Getting actual storage size on Android is complex and may require native code
      // This is a simplified approach
      return StorageInfo(
        totalBytes: 64 * 1024 * 1024 * 1024, // Default to 64GB, should be detected properly
        availableBytes: 32 * 1024 * 1024 * 1024, // Default to 32GB available
        usedBytes: 32 * 1024 * 1024 * 1024,
        deviceModel: androidInfo.model,
        deviceName: '${androidInfo.manufacturer} ${androidInfo.model}',
      );
    }
    
    throw Exception('Unable to access external storage');
  }

  Future<StorageInfo> _getIosStorageInfo() async {
    final iosInfo = await _deviceInfo.iosInfo;
    // iOS storage detection is limited due to sandboxing
    // This is a simplified approach
    return StorageInfo(
      totalBytes: 128 * 1024 * 1024 * 1024, // Default to 128GB
      availableBytes: 64 * 1024 * 1024 * 1024, // Default to 64GB available
      usedBytes: 64 * 1024 * 1024 * 1024,
      deviceModel: iosInfo.model,
      deviceName: iosInfo.name,
    );
  }

  Future<StorageInfo> _getMacosStorageInfo() async {
    final macosInfo = await _deviceInfo.macOsInfo;
    // macOS storage detection would need native implementation
    return StorageInfo(
      totalBytes: 512 * 1024 * 1024 * 1024, // Default to 512GB
      availableBytes: 256 * 1024 * 1024 * 1024,
      usedBytes: 256 * 1024 * 1024 * 1024,
      deviceModel: macosInfo.model,
      deviceName: macosInfo.computerName,
    );
  }

  Future<StorageInfo> _getWindowsStorageInfo() async {
    final windowsInfo = await _deviceInfo.windowsInfo;
    // Windows storage detection would need native implementation
    return StorageInfo(
      totalBytes: 1024 * 1024 * 1024 * 1024, // Default to 1TB
      availableBytes: 512 * 1024 * 1024 * 1024,
      usedBytes: 512 * 1024 * 1024 * 1024,
      deviceModel: windowsInfo.productName,
      deviceName: windowsInfo.computerName,
    );
  }

  Future<StorageInfo> _getLinuxStorageInfo() async {
    final linuxInfo = await _deviceInfo.linuxInfo;
    // Linux storage detection would need native implementation
    return StorageInfo(
      totalBytes: 512 * 1024 * 1024 * 1024, // Default to 512GB
      availableBytes: 256 * 1024 * 1024 * 1024,
      usedBytes: 256 * 1024 * 1024 * 1024,
      deviceModel: linuxInfo.prettyName,
      deviceName: linuxInfo.name,
    );
  }
}

class StorageInfo {
  final int totalBytes;
  final int availableBytes;
  final int usedBytes;
  final String deviceModel;
  final String deviceName;

  StorageInfo({
    required this.totalBytes,
    required this.availableBytes,
    required this.usedBytes,
    required this.deviceModel,
    required this.deviceName,
  });

  int get totalGB => (totalBytes / (1024 * 1024 * 1024)).round();
  int get availableGB => (availableBytes / (1024 * 1024 * 1024)).round();
  int get usedGB => (usedBytes / (1024 * 1024 * 1024)).round();

  String get formattedTotal => _formatBytes(totalBytes);
  String get formattedAvailable => _formatBytes(availableBytes);
  String get formattedUsed => _formatBytes(usedBytes);

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '${bytes}B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)}KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)}MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }
}