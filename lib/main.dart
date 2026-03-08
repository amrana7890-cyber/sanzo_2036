import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'core/themes/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(SanzoApp());
}

class SanzoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Sanzo 2036',
      theme: AppTheme.darkTheme,
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
