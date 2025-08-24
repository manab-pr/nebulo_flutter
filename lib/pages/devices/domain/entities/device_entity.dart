import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_entity.freezed.dart';

@freezed
class Device with _$Device {
  const factory Device({
    required String id,
    required String userId,
    required String name,
    required String ipAddress,
    required DeviceType type,
    required int totalStorage,
    required int usedStorage,
    required int availableStorage,
    required DeviceStatus status,
    required DateTime lastHeartbeat,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Device;

  const Device._();

  double get storageUsagePercentage {
    if (totalStorage == 0) return 0;
    return (usedStorage / totalStorage) * 100;
  }

  String get formattedTotalStorage => _formatBytes(totalStorage);
  String get formattedUsedStorage => _formatBytes(usedStorage);
  String get formattedAvailableStorage => _formatBytes(availableStorage);

  bool get isOnline => status == DeviceStatus.online;
  bool get isOffline => status == DeviceStatus.offline;

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '${bytes}B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)}KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)}MB';
    if (bytes < 1024 * 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
    return '${(bytes / (1024 * 1024 * 1024 * 1024)).toStringAsFixed(1)}TB';
  }
}

enum DeviceType {
  laptop,
  mobile,
  desktop,
  tablet;

  String get displayName {
    switch (this) {
      case DeviceType.laptop:
        return 'Laptop';
      case DeviceType.mobile:
        return 'Mobile';
      case DeviceType.desktop:
        return 'Desktop';
      case DeviceType.tablet:
        return 'Tablet';
    }
  }
}

enum DeviceStatus {
  online,
  offline;

  String get displayName {
    switch (this) {
      case DeviceStatus.online:
        return 'Online';
      case DeviceStatus.offline:
        return 'Offline';
    }
  }
}