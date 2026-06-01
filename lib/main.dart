import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
// import 'screens/home/home_screen.dart';
import 'services/hive_service.dart';
import 'screens/main_screen.dart';

import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();
  await NotificationService.initialize();

  runApp(
    const ProviderScope(
      child: Hard75App(),
    ),
  );
}

class Hard75App extends StatelessWidget {
  const Hard75App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '75 Hard Tracker',
      theme: AppTheme.darkTheme,
      home: const MainScreen(),
    );
  }
}