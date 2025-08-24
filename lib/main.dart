import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'commons/theme/app_theme.dart';
import 'routes/app_router.dart';
import 'commons/services/auth_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for auth storage
  await AuthStorageService.instance.initialize();
  
  runApp(
    const ProviderScope(
      child: NebuloApp(),
    ),
  );
}

class NebuloApp extends ConsumerWidget {
  const NebuloApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Nebulo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}