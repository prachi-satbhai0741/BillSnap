import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:billsnap/utils/constants.dart';
import 'package:billsnap/screens/home_screen.dart';
import 'package:billsnap/screens/landing_screen.dart';
import 'package:billsnap/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
  );

  // Initialize Notifications
  final notificationService = NotificationService();
  await notificationService.init();
  await notificationService.requestPermissions();

  // Check if user has seen the landing page
  final prefs = await SharedPreferences.getInstance();
  final hasSeenLanding = prefs.getBool('hasSeenLanding') ?? false;

  runApp(
    ProviderScope(
      child: BillSnapApp(showLanding: !hasSeenLanding),
    ),
  );
}

class BillSnapApp extends StatelessWidget {
  final bool showLanding;

  const BillSnapApp({super.key, required this.showLanding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BillSnap',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD0BCFF),
          brightness: Brightness.dark,
          surface: const Color(0xFF1C1B1F),
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: showLanding ? const LandingScreen() : const HomeScreen(),
    );
  }
}
