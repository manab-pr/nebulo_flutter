import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../pages/auth/presentation/views/login_page.dart';
import '../pages/auth/presentation/views/register_page.dart';
import '../pages/auth/presentation/views/otp_verification_page.dart';
import '../pages/auth/presentation/views/splash_page.dart';
import '../pages/devices/presentation/views/device_list_page.dart';
import '../pages/devices/presentation/views/add_device_page.dart';
import '../pages/files/presentation/views/file_list_page.dart';
import '../pages/files/presentation/views/file_upload_page.dart';
import '../pages/storage/presentation/views/storage_dashboard_page.dart';
import '../pages/transfers/presentation/views/transfer_list_page.dart';

// Route names
class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String otpVerification = '/otp-verification';
  static const String deviceList = '/devices';
  static const String addDevice = '/add-device';
  static const String fileList = '/files';
  static const String fileUpload = '/file-upload';
  static const String storageDashboard = '/storage';
  static const String transferList = '/transfers';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      // Splash and Auth routes
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.otpVerification,
        builder: (context, state) {
          final phoneNumber = state.extra as String? ?? '';
          return OtpVerificationPage(phoneNumber: phoneNumber);
        },
      ),
      
      // Main app routes
      ShellRoute(
        builder: (context, state, child) => MainNavigationShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.deviceList,
            builder: (context, state) => const DeviceListPage(),
          ),
          GoRoute(
            path: AppRoutes.fileList,
            builder: (context, state) => const FileListPage(),
          ),
          GoRoute(
            path: AppRoutes.storageDashboard,
            builder: (context, state) => const StorageDashboardPage(),
          ),
          GoRoute(
            path: AppRoutes.transferList,
            builder: (context, state) => const TransferListPage(),
          ),
        ],
      ),
      
      // Modal routes
      GoRoute(
        path: AppRoutes.addDevice,
        builder: (context, state) => const AddDevicePage(),
      ),
      GoRoute(
        path: AppRoutes.fileUpload,
        builder: (context, state) => const FileUploadPage(),
      ),
    ],
  );
});

// Main navigation shell with bottom navigation
class MainNavigationShell extends StatelessWidget {
  final Widget child;
  
  const MainNavigationShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _getCurrentIndex(context),
        onTap: (index) => _onTabTapped(context, index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.devices),
            label: 'Devices',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'Files',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Storage',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sync_alt),
            label: 'Transfers',
          ),
        ],
      ),
    );
  }

  int _getCurrentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    switch (location) {
      case AppRoutes.deviceList:
        return 0;
      case AppRoutes.fileList:
        return 1;
      case AppRoutes.storageDashboard:
        return 2;
      case AppRoutes.transferList:
        return 3;
      default:
        return 0;
    }
  }

  void _onTabTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRoutes.deviceList);
        break;
      case 1:
        context.go(AppRoutes.fileList);
        break;
      case 2:
        context.go(AppRoutes.storageDashboard);
        break;
      case 3:
        context.go(AppRoutes.transferList);
        break;
    }
  }
}