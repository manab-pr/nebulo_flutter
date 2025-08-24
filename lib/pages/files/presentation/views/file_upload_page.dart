import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import '../../../../commons/constants/colors.dart';
import '../../../../commons/constants/app_constants.dart';
import '../../../devices/domain/entities/device_entity.dart';

class FileUploadPage extends ConsumerStatefulWidget {
  const FileUploadPage({super.key});

  @override
  ConsumerState<FileUploadPage> createState() => _FileUploadPageState();
}

class _FileUploadPageState extends ConsumerState<FileUploadPage> {
  List<PlatformFile> _selectedFiles = [];
  List<Device> _selectedDevices = [];
  bool _isUploading = false;
  double _uploadProgress = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Files'),
        actions: [
          if (_selectedFiles.isNotEmpty && _selectedDevices.isNotEmpty && !_isUploading)
            TextButton(
              onPressed: _handleUpload,
              child: const Text(
                'Upload',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          if (_isUploading) _buildUploadProgress(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildUploadProgress() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.cloud_upload, color: AppColors.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Uploading files...',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${(_uploadProgress * 100).toInt()}% complete',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: _uploadProgress,
            backgroundColor: AppColors.grey200,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_selectedFiles.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: [
        _buildSelectedFilesHeader(),
        Expanded(child: _buildSelectedFilesList()),
        _buildDeviceSelectionHeader(),
        Expanded(child: _buildDeviceSelection()),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Upload illustration
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(60),
              ),
              child: const Icon(
                Icons.cloud_upload,
                size: 60,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            
            const Text(
              'Upload Files',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            
            Text(
              'Select files and choose target devices to upload them to.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            
            // Upload buttons
            ElevatedButton.icon(
              onPressed: _pickFiles,
              icon: const Icon(Icons.file_upload),
              label: const Text('Select Files'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
            ),
            const SizedBox(height: 12),
            
            OutlinedButton.icon(
              onPressed: _pickImages,
              icon: const Icon(Icons.photo_library),
              label: const Text('Select Images'),
            ),
            
            const SizedBox(height: 32),
            
            // Info card
            _buildInfoCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedFilesHeader() {
    final totalSize = _selectedFiles.fold<int>(
      0,
      (sum, file) => sum + (file.size ?? 0),
    );

    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_selectedFiles.length} file${_selectedFiles.length == 1 ? '' : 's'} selected',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Total size: ${_formatBytes(totalSize)}',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _clearSelection,
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedFilesList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
      itemCount: _selectedFiles.length,
      itemBuilder: (context, index) {
        final file = _selectedFiles[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: _getFileTypeColor(file.extension).withOpacity(0.1),
              child: Icon(
                _getFileTypeIcon(file.extension),
                color: _getFileTypeColor(file.extension),
              ),
            ),
            title: Text(
              file.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(_formatBytes(file.size ?? 0)),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => _removeFile(index),
            ),
          ),
        );
      },
    );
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
                  'File Distribution',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.info,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Files will be automatically distributed across your connected devices for redundancy and availability.',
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

  Future<void> _pickFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.any,
      );

      if (result != null) {
        setState(() {
          _selectedFiles.addAll(result.files);
        });
      }
    } catch (e) {
      _showErrorSnackBar('Failed to pick files: ${e.toString()}');
    }
  }

  Future<void> _pickImages() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.image,
      );

      if (result != null) {
        setState(() {
          _selectedFiles.addAll(result.files);
        });
      }
    } catch (e) {
      _showErrorSnackBar('Failed to pick images: ${e.toString()}');
    }
  }

  void _removeFile(int index) {
    setState(() {
      _selectedFiles.removeAt(index);
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedFiles.clear();
    });
  }

  Future<void> _handleUpload() async {
    if (_selectedFiles.isEmpty || _selectedDevices.isEmpty) return;

    setState(() {
      _isUploading = true;
      _uploadProgress = 0.0;
    });

    try {
      // TODO: Implement actual file upload to selected devices
      // For now, simulate upload progress
      for (int i = 0; i <= 100; i += 10) {
        await Future.delayed(const Duration(milliseconds: 200));
        if (mounted) {
          setState(() {
            _uploadProgress = i / 100.0;
          });
        }
      }

      // Show success message with device info
      final deviceNames = _selectedDevices.map((d) => d.name).join(', ');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${_selectedFiles.length} file(s) uploaded to ${_selectedDevices.length} device(s): $deviceNames'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );

        // Navigate back
        context.pop();
      }
    } catch (e) {
      _showErrorSnackBar('Upload failed: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
          _uploadProgress = 0.0;
        });
      }
    }
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildDeviceSelectionHeader() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Row(
        children: [
          const Icon(Icons.devices, color: AppColors.primary, size: 20),
          const SizedBox(width: 8),
          const Text(
            'Select Target Devices',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: _showAvailableDevices,
            child: Text('${_selectedDevices.length} selected'),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceSelection() {
    if (_selectedDevices.isEmpty) {
      return _buildNoDevicesSelected();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
      itemCount: _selectedDevices.length,
      itemBuilder: (context, index) {
        final device = _selectedDevices[index];
        return _buildDeviceCard(device);
      },
    );
  }

  Widget _buildNoDevicesSelected() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Icon(
                Icons.devices,
                size: 40,
                color: AppColors.grey400,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No Devices Selected',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Select target devices to upload your files to.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _showAvailableDevices,
              icon: const Icon(Icons.add),
              label: const Text('Select Devices'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceCard(Device device) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: _getDeviceIcon(device.type),
        title: Text(device.name),
        subtitle: Text('${device.ipAddress} • ${_formatBytes(device.availableStorage)} available'),
        trailing: IconButton(
          icon: const Icon(Icons.close, color: AppColors.error),
          onPressed: () => _removeDevice(device),
        ),
      ),
    );
  }

  Widget _getDeviceIcon(DeviceType type) {
    IconData iconData;
    switch (type) {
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
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        iconData,
        size: 20,
        color: AppColors.primary,
      ),
    );
  }

  void _showAvailableDevices() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _DeviceSelectionBottomSheet(
        onDevicesSelected: (devices) {
          setState(() {
            _selectedDevices = devices;
          });
        },
        selectedDevices: _selectedDevices,
      ),
    );
  }

  void _removeDevice(Device device) {
    setState(() {
      _selectedDevices.remove(device);
    });
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '${bytes}B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)}KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)}MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }

  IconData _getFileTypeIcon(String? extension) {
    if (extension == null) return Icons.insert_drive_file;
    
    final ext = extension.toLowerCase();
    if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(ext)) {
      return Icons.image;
    } else if (['mp4', 'avi', 'mkv', 'mov', 'wmv'].contains(ext)) {
      return Icons.video_file;
    } else if (['mp3', 'wav', 'flac', 'aac'].contains(ext)) {
      return Icons.audio_file;
    } else if (['pdf', 'doc', 'docx', 'txt'].contains(ext)) {
      return Icons.description;
    } else if (['zip', 'rar', '7z', 'tar'].contains(ext)) {
      return Icons.folder_zip;
    }
    return Icons.insert_drive_file;
  }

  Color _getFileTypeColor(String? extension) {
    if (extension == null) return Colors.grey;
    
    final ext = extension.toLowerCase();
    if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(ext)) {
      return Colors.green;
    } else if (['mp4', 'avi', 'mkv', 'mov', 'wmv'].contains(ext)) {
      return Colors.red;
    } else if (['mp3', 'wav', 'flac', 'aac'].contains(ext)) {
      return Colors.purple;
    } else if (['pdf', 'doc', 'docx', 'txt'].contains(ext)) {
      return Colors.blue;
    } else if (['zip', 'rar', '7z', 'tar'].contains(ext)) {
      return Colors.orange;
    }
    return Colors.grey;
  }
}

class _DeviceSelectionBottomSheet extends StatefulWidget {
  final Function(List<Device>) onDevicesSelected;
  final List<Device> selectedDevices;

  const _DeviceSelectionBottomSheet({
    required this.onDevicesSelected,
    required this.selectedDevices,
  });

  @override
  State<_DeviceSelectionBottomSheet> createState() => _DeviceSelectionBottomSheetState();
}

class _DeviceSelectionBottomSheetState extends State<_DeviceSelectionBottomSheet> {
  late List<Device> _selectedDevices;
  final List<Device> _availableDevices = []; // TODO: Load from device provider

  @override
  void initState() {
    super.initState();
    _selectedDevices = List.from(widget.selectedDevices);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.grey300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Row(
              children: [
                const Text(
                  'Select Target Devices',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    widget.onDevicesSelected(_selectedDevices);
                    Navigator.pop(context);
                  },
                  child: Text('Done (${_selectedDevices.length})'),
                ),
              ],
            ),
          ),
          
          // Device list
          Expanded(
            child: _availableDevices.isEmpty 
                ? _buildEmptyDeviceState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                    itemCount: _availableDevices.length,
                    itemBuilder: (context, index) {
                      final device = _availableDevices[index];
                      final isSelected = _selectedDevices.any((d) => d.id == device.id);
                      
                      return _buildSelectableDeviceCard(device, isSelected);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyDeviceState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Icon(
                Icons.devices_other,
                size: 40,
                color: AppColors.grey400,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No Devices Available',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Connect and register devices to upload files to them.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectableDeviceCard(Device device, bool isSelected) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: _getDeviceIcon(device.type),
        title: Text(device.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(device.ipAddress),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: device.status == DeviceStatus.online 
                        ? AppColors.deviceOnline 
                        : AppColors.deviceOffline,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${_formatBytes(device.availableStorage)} available',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Checkbox(
          value: isSelected,
          onChanged: device.status == DeviceStatus.online
              ? (value) => _toggleDeviceSelection(device, value ?? false)
              : null,
        ),
        onTap: device.status == DeviceStatus.online
            ? () => _toggleDeviceSelection(device, !isSelected)
            : null,
      ),
    );
  }

  Widget _getDeviceIcon(DeviceType type) {
    IconData iconData;
    switch (type) {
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
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        iconData,
        size: 20,
        color: AppColors.primary,
      ),
    );
  }

  void _toggleDeviceSelection(Device device, bool selected) {
    setState(() {
      if (selected) {
        if (!_selectedDevices.any((d) => d.id == device.id)) {
          _selectedDevices.add(device);
        }
      } else {
        _selectedDevices.removeWhere((d) => d.id == device.id);
      }
    });
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '${bytes}B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)}KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)}MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }
}