import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'views/splash_screen.dart';
import 'views/auth/login_screen.dart';
import 'views/dashboard/dashboard_screen.dart';
import 'views/admin/admin_dashboard_screen.dart';
import 'utils/theme.dart';
import 'controllers/auth_controller.dart';
import 'controllers/token_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp();
  
  // Initialize GetX Controllers
  Get.put(AuthController());
  Get.put(TokenController());
  
  runApp(const KUTBApp());
}

class KUTBApp extends StatelessWidget {
  const KUTBApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'KUTB - Kannur University',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
      getPages: [
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/dashboard', page: () => const DashboardScreen()),
        GetPage(name: '/admin-dashboard', page: () => const AdminDashboardScreen()),
      ],
    );
  }
}
