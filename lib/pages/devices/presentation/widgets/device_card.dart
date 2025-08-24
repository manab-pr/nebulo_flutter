import 'package:flutter/material.dart';
import '../../../../commons/constants/colors.dart';
import '../../../../commons/constants/app_constants.dart';
import '../../domain/entities/device_entity.dart';

class DeviceCard extends StatelessWidget {
  final Device device;
  final VoidCallback? onTap;

  const DeviceCard({
    super.key,
    required this.device,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with device icon, name, and status
              Row(
                children: [
                  _buildDeviceIcon(),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          device.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            _buildStatusIndicator(),
                            const SizedBox(width: 8),
                            Text(
                              device.type.displayName,
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _buildStoragePercentage(),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Storage progress bar
              _buildStorageProgressBar(),
              
              const SizedBox(height: 8),
              
              // Storage details
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${device.formattedUsedStorage} used',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    '${device.formattedAvailableStorage} free',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // IP Address and last heartbeat
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.wifi,
                        size: 14,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        device.ipAddress,
                        style: TextStyle(
                          color: AppColors.textTertiary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    _formatLastSeen(),
                    style: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceIcon() {
    IconData iconData;
    switch (device.type) {
      case DeviceType.laptop:
        iconData = Icons.laptop;
        break;
      case DeviceType.mobile:
        iconData = Icons.phone_android;
        break;
      case DeviceType.desktop:
        iconData = Icons.computer;
        break;
      case DeviceType.tablet:
        iconData = Icons.tablet;
        break;
    }

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        iconData,
        size: 24,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildStatusIndicator() {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: device.isOnline ? AppColors.deviceOnline : AppColors.deviceOffline,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildStoragePercentage() {
    final percentage = device.storageUsagePercentage;
    final color = percentage > 90 
        ? AppColors.error 
        : percentage > 70 
            ? AppColors.warning 
            : AppColors.success;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '${percentage.toStringAsFixed(0)}%',
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildStorageProgressBar() {
    final percentage = device.storageUsagePercentage / 100;
    final color = percentage > 0.9 
        ? AppColors.error 
        : percentage > 0.7 
            ? AppColors.warning 
            : AppColors.primary;
    
    return Container(
      height: 6,
      decoration: BoxDecoration(
        color: AppColors.grey200,
        borderRadius: BorderRadius.circular(3),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: percentage,
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ),
    );
  }

  String _formatLastSeen() {
    final now = DateTime.now();
    final difference = now.difference(device.lastHeartbeat);

    if (device.isOnline) {
      return 'Active now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}