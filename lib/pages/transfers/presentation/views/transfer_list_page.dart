import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../commons/constants/colors.dart';
import '../../../../commons/constants/app_constants.dart';

class TransferListPage extends ConsumerStatefulWidget {
  const TransferListPage({super.key});

  @override
  ConsumerState<TransferListPage> createState() => _TransferListPageState();
}

class _TransferListPageState extends ConsumerState<TransferListPage> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transfers'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshTransfers,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
            Tab(text: 'Failed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _TransferListView(status: TransferStatus.active),
          _TransferListView(status: TransferStatus.completed),
          _TransferListView(status: TransferStatus.failed),
        ],
      ),
    );
  }

  Future<void> _refreshTransfers() async {
    // TODO: Implement transfer refresh logic
    await Future.delayed(const Duration(seconds: 1));
  }
}

class _TransferListView extends StatefulWidget {
  final TransferStatus status;
  
  const _TransferListView({required this.status});

  @override
  State<_TransferListView> createState() => _TransferListViewState();
}

class _TransferListViewState extends State<_TransferListView> {
  @override
  Widget build(BuildContext context) {
    final List<Transfer> transfers = [];
    
    if (transfers.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: _refreshTransfers,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        itemCount: transfers.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _TransferCard(transfer: transfers[index]),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    String title;
    String subtitle;
    IconData icon;

    switch (widget.status) {
      case TransferStatus.active:
        title = 'No Active Transfers';
        subtitle = 'All transfers have completed or there are no pending transfers.';
        icon = Icons.sync_alt;
        break;
      case TransferStatus.completed:
        title = 'No Completed Transfers';
        subtitle = 'Completed transfers will appear here.';
        icon = Icons.check_circle_outline;
        break;
      case TransferStatus.failed:
        title = 'No Failed Transfers';
        subtitle = 'Failed transfers will appear here for retry.';
        icon = Icons.error_outline;
        break;
    }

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
              child: Icon(
                icon,
                size: 40,
                color: AppColors.grey400,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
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

  Future<void> _refreshTransfers() async {
    // TODO: Implement transfer refresh logic
    await Future.delayed(const Duration(seconds: 1));
  }

}

class _TransferCard extends StatelessWidget {
  final Transfer transfer;

  const _TransferCard({required this.transfer});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // File name and status
            Row(
              children: [
                Icon(
                  _getFileIcon(),
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    transfer.fileName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _buildStatusChip(),
              ],
            ),
            const SizedBox(height: 12),
            
            // Transfer info
            Row(
              children: [
                Icon(
                  Icons.devices,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '${transfer.sourceDevice} → ${transfer.targetDevice}',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ),
                Text(
                  _formatBytes(transfer.fileSize),
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            
            if (transfer.status == TransferStatus.active) ...[
              const SizedBox(height: 16),
              _buildActiveTransferInfo(),
            ] else if (transfer.status == TransferStatus.completed) ...[
              const SizedBox(height: 12),
              _buildCompletedTransferInfo(),
            ] else if (transfer.status == TransferStatus.failed) ...[
              const SizedBox(height: 12),
              _buildFailedTransferInfo(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    Color color;
    String text;
    IconData icon;

    switch (transfer.status) {
      case TransferStatus.active:
        color = AppColors.info;
        text = 'Active';
        icon = Icons.sync;
        break;
      case TransferStatus.completed:
        color = AppColors.success;
        text = 'Completed';
        icon = Icons.check_circle;
        break;
      case TransferStatus.failed:
        color = AppColors.error;
        text = 'Failed';
        icon = Icons.error;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveTransferInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress bar
        Container(
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.grey200,
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: transfer.progress,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        
        // Progress text
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${_formatBytes(transfer.transferredBytes)} of ${_formatBytes(transfer.fileSize)}',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            Text(
              '${(transfer.progress * 100).toStringAsFixed(0)}%',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        
        if (transfer.estimatedTimeRemaining != null) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.schedule,
                size: 12,
                color: AppColors.textTertiary,
              ),
              const SizedBox(width: 4),
              Text(
                'ETA: ${_formatDuration(transfer.estimatedTimeRemaining!)}',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildCompletedTransferInfo() {
    final duration = transfer.completedTime != null
        ? transfer.completedTime!.difference(transfer.startTime)
        : const Duration(seconds: 0);

    return Row(
      children: [
        Icon(
          Icons.access_time,
          size: 14,
          color: AppColors.textSecondary,
        ),
        const SizedBox(width: 4),
        Text(
          'Completed in ${_formatDuration(duration)}',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        const Spacer(),
        Text(
          _formatTime(transfer.completedTime ?? DateTime.now()),
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildFailedTransferInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (transfer.failureReason != null) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.warning,
                size: 14,
                color: AppColors.error,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  transfer.failureReason!,
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        
        Row(
          children: [
            TextButton.icon(
              onPressed: () {
                // TODO: Implement retry logic
              },
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Retry'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              ),
            ),
          ],
        ),
      ],
    );
  }

  IconData _getFileIcon() {
    final extension = transfer.fileName.split('.').last.toLowerCase();
    
    if (['jpg', 'jpeg', 'png', 'gif'].contains(extension)) {
      return Icons.image;
    } else if (['mp4', 'avi', 'mkv'].contains(extension)) {
      return Icons.video_file;
    } else if (['mp3', 'wav', 'flac'].contains(extension)) {
      return Icons.audio_file;
    } else if (['pdf', 'doc', 'docx'].contains(extension)) {
      return Icons.description;
    } else if (['zip', 'rar', 'tar', 'gz'].contains(extension)) {
      return Icons.folder_zip;
    }
    return Icons.insert_drive_file;
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '${bytes}B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)}KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)}MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }

  String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m';
    } else {
      return '${duration.inSeconds}s';
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}

// Transfer model
class Transfer {
  final String id;
  final String fileName;
  final int fileSize;
  final String sourceDevice;
  final String targetDevice;
  final TransferStatus status;
  final double progress;
  final int transferredBytes;
  final DateTime startTime;
  final DateTime? completedTime;
  final Duration? estimatedTimeRemaining;
  final String? failureReason;

  Transfer({
    required this.id,
    required this.fileName,
    required this.fileSize,
    required this.sourceDevice,
    required this.targetDevice,
    required this.status,
    required this.progress,
    required this.transferredBytes,
    required this.startTime,
    this.completedTime,
    this.estimatedTimeRemaining,
    this.failureReason,
  });
}

enum TransferStatus { active, completed, failed }