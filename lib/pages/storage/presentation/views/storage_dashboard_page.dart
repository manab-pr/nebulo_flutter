import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../commons/constants/colors.dart';
import '../../../../commons/constants/app_constants.dart';

class StorageDashboardPage extends ConsumerStatefulWidget {
  const StorageDashboardPage({super.key});

  @override
  ConsumerState<StorageDashboardPage> createState() => _StorageDashboardPageState();
}

class _StorageDashboardPageState extends ConsumerState<StorageDashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Storage Analytics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          children: [
            // Overall storage summary
            _buildStorageSummaryCard(),
            const SizedBox(height: 16),
            
            // Storage breakdown by device
            _buildDeviceStorageSection(),
            const SizedBox(height: 16),
            
            // Storage usage trends
            _buildStorageTrendsSection(),
            const SizedBox(height: 16),
            
            // File type breakdown
            _buildFileTypeBreakdownSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageSummaryCard() {
    const totalStorage = 1024; // 1 TB in GB
    const usedStorage = 384; // 384 GB
    const availableStorage = totalStorage - usedStorage;
    const usagePercentage = (usedStorage / totalStorage) * 100;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Total Storage',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Storage ring chart
            Row(
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: Stack(
                    children: [
                      // Background circle
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.grey200,
                        ),
                      ),
                      
                      // Progress arc
                      CustomPaint(
                        size: const Size(120, 120),
                        painter: _StorageRingPainter(usagePercentage / 100),
                      ),
                      
                      // Center text
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${usagePercentage.toStringAsFixed(0)}%',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            const Text(
                              'Used',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStorageRow(
                        'Used Storage',
                        '${usedStorage}GB',
                        AppColors.primary,
                      ),
                      const SizedBox(height: 8),
                      _buildStorageRow(
                        'Available',
                        '${availableStorage}GB',
                        AppColors.grey400,
                      ),
                      const SizedBox(height: 8),
                      _buildStorageRow(
                        'Total Capacity',
                        '${totalStorage}GB',
                        AppColors.textPrimary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageRow(String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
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

  Widget _buildDeviceStorageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Storage by Device',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        
        // Device storage cards
        _buildDeviceStorageCard(
          'MacBook Pro',
          Icons.laptop,
          usedGB: 256,
          totalGB: 512,
        ),
        const SizedBox(height: 8),
        _buildDeviceStorageCard(
          'iPhone 15 Pro',
          Icons.phone_android,
          usedGB: 128,
          totalGB: 256,
        ),
        const SizedBox(height: 8),
        _buildDeviceStorageCard(
          'iPad Air',
          Icons.tablet,
          usedGB: 64,
          totalGB: 256,
        ),
      ],
    );
  }

  Widget _buildDeviceStorageCard(
    String deviceName,
    IconData icon,
    {required int usedGB, required int totalGB}
  ) {
    final usagePercentage = (usedGB / totalGB) * 100;
    final availableGB = totalGB - usedGB;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    deviceName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
                Text(
                  '${usagePercentage.toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: usagePercentage > 80 ? AppColors.error : AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Progress bar
            Container(
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.grey200,
                borderRadius: BorderRadius.circular(3),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: usagePercentage / 100,
                child: Container(
                  decoration: BoxDecoration(
                    color: usagePercentage > 80 ? AppColors.error : AppColors.primary,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${usedGB}GB used',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '${availableGB}GB free',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageTrendsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Storage Usage Trend',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Simple chart placeholder
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.grey50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.grey200),
              ),
              child: const Center(
                child: Text(
                  'Storage Usage Chart\n(Last 30 Days)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTrendStat('This Month', '+24GB'),
                _buildTrendStat('This Week', '+6GB'),
                _buildTrendStat('Today', '+1.2GB'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendStat(String period, String change) {
    return Column(
      children: [
        Text(
          change,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColors.success,
          ),
        ),
        Text(
          period,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildFileTypeBreakdownSection() {
    final fileTypes = [
      {'type': 'Documents', 'size': '85GB', 'percentage': 22.1, 'color': Colors.blue},
      {'type': 'Images', 'size': '120GB', 'percentage': 31.3, 'color': Colors.green},
      {'type': 'Videos', 'size': '150GB', 'percentage': 39.1, 'color': Colors.red},
      {'type': 'Music', 'size': '20GB', 'percentage': 5.2, 'color': Colors.purple},
      {'type': 'Others', 'size': '9GB', 'percentage': 2.3, 'color': Colors.orange},
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Storage by File Type',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            ...fileTypes.map((fileType) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: fileType['color'] as Color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      fileType['type'] as String,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                  Text(
                    fileType['size'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${(fileType['percentage'] as double).toStringAsFixed(1)}%',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Future<void> _refreshData() async {
    // TODO: Implement data refresh
    await Future.delayed(const Duration(seconds: 1));
  }
}

class _StorageRingPainter extends CustomPainter {
  final double progress;
  
  _StorageRingPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;
    const strokeWidth = 12.0;

    // Background arc
    final backgroundPaint = Paint()
      ..color = AppColors.grey200
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const startAngle = -90 * 3.14159 / 180; // Start from top
    final sweepAngle = 2 * 3.14159 * progress; // Progress in radians

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}