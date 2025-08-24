import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../commons/constants/colors.dart';
import '../../../../commons/constants/app_constants.dart';
import '../../../../commons/services/storage_service.dart';
import '../../domain/entities/device_entity.dart';

class AddDevicePage extends ConsumerStatefulWidget {
  const AddDevicePage({super.key});

  @override
  ConsumerState<AddDevicePage> createState() => _AddDevicePageState();
}

class _AddDevicePageState extends ConsumerState<AddDevicePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ipAddressController = TextEditingController();
  
  DeviceType _selectedDeviceType = DeviceType.laptop;
  bool _isLoading = false;
  bool _isDetectingStorage = false;
  StorageInfo? _storageInfo;

  @override
  void dispose() {
    _nameController.dispose();
    _ipAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Device'),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _handleSaveDevice,
            child: _isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    'Save',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          children: [
            // Header section
            _buildHeader(),
            const SizedBox(height: 32),

            // Device name field
            _buildDeviceNameField(),
            const SizedBox(height: 16),

            // Device type selection
            _buildDeviceTypeSection(),
            const SizedBox(height: 16),

            // IP address field
            _buildIpAddressField(),
            const SizedBox(height: 16),

            // Storage capacity field
            _buildStorageField(),
            const SizedBox(height: 32),

            // Info card
            _buildInfoCard(),
            const SizedBox(height: 24),

            // Add button
            _buildAddButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            _getDeviceIcon(_selectedDeviceType),
            size: 40,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Add New Device',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Connect your device to expand your storage network',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDeviceNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: const InputDecoration(
        labelText: 'Device Name',
        hintText: 'e.g., MacBook Pro, Windows Desktop',
        prefixIcon: Icon(Icons.edit),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter a device name';
        }
        if (value.trim().length < 2) {
          return 'Device name must be at least 2 characters';
        }
        return null;
      },
    );
  }

  Widget _buildDeviceTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Device Type',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: DeviceType.values.map((type) {
            final isSelected = _selectedDeviceType == type;
            return GestureDetector(
              onTap: () => setState(() => _selectedDeviceType = type),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.grey100,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey300,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getDeviceIcon(type),
                      size: 18,
                      color: isSelected ? AppColors.white : AppColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      type.displayName,
                      style: TextStyle(
                        color: isSelected ? AppColors.white : AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildIpAddressField() {
    return TextFormField(
      controller: _ipAddressController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'IP Address',
        hintText: 'e.g., 192.168.1.100',
        prefixIcon: Icon(Icons.wifi),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter an IP address';
        }
        // Basic IP validation
        final ipRegex = RegExp(r'^(\d{1,3}\.){3}\d{1,3}$');
        if (!ipRegex.hasMatch(value.trim())) {
          return 'Please enter a valid IP address';
        }
        return null;
      },
    );
  }

  Widget _buildStorageField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_storageInfo == null) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.grey300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.storage,
                  size: 48,
                  color: AppColors.primary,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Detect Storage',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Automatically detect available storage on this device',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _isDetectingStorage ? null : _detectStorage,
                  icon: _isDetectingStorage
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.search),
                  label: Text(_isDetectingStorage ? 'Detecting...' : 'Detect Storage'),
                ),
              ],
            ),
          ),
        ] else ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.success),
              borderRadius: BorderRadius.circular(8),
              color: AppColors.success.withOpacity(0.05),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.storage, color: AppColors.success),
                    const SizedBox(width: 8),
                    const Text(
                      'Storage Detected',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: _detectStorage,
                      child: const Text('Re-detect'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildStorageInfoRow('Device Name:', _storageInfo!.deviceName),
                const SizedBox(height: 8),
                _buildStorageInfoRow('Total Storage:', _storageInfo!.formattedTotal),
                const SizedBox(height: 8),
                _buildStorageInfoRow('Available:', _storageInfo!.formattedAvailable),
                const SizedBox(height: 8),
                _buildStorageInfoRow('Used:', _storageInfo!.formattedUsed),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStorageInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Future<void> _detectStorage() async {
    setState(() {
      _isDetectingStorage = true;
    });

    try {
      final storageInfo = await StorageService.instance.getStorageInfo();
      setState(() {
        _storageInfo = storageInfo;
        // Auto-populate device name if empty
        if (_nameController.text.isEmpty && storageInfo != null) {
          _nameController.text = storageInfo.deviceName;
        }
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Storage detected successfully!'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to detect storage: ${e.toString()}'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isDetectingStorage = false;
        });
      }
    }
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.info.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.info.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.info,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Device Setup Instructions',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.info,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'After adding your device, you\'ll need to install and run the Nebulo client software on the device to enable storage sharing.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _handleSaveDevice,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      child: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: AppColors.white,
                strokeWidth: 2,
              ),
            )
          : const Text(
              'Add Device',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
    );
  }

  IconData _getDeviceIcon(DeviceType type) {
    switch (type) {
      case DeviceType.laptop:
        return Icons.laptop;
      case DeviceType.mobile:
        return Icons.phone_android;
      case DeviceType.desktop:
        return Icons.computer;
      case DeviceType.tablet:
        return Icons.tablet;
    }
  }

  Future<void> _handleSaveDevice() async {
    if (!_formKey.currentState!.validate()) return;

    // Check if storage has been detected
    if (_storageInfo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please detect storage before adding the device'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // TODO: Implement actual device registration
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call

      final deviceName = _nameController.text.trim();

      // Show success message with storage info
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$deviceName has been added with ${_storageInfo!.formattedTotal} storage'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );

        // Navigate back
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to add device: ${e.toString()}'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}