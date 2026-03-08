import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/themes/app_theme.dart';
import '../../controllers/auth_controller.dart';
import '../../widgets/avatar_widget.dart';

class LoginScreen extends StatelessWidget {
  final AuthController authCtrl = Get.find<AuthController>();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // خلفية متحركة (Rive)
          Positioned.fill(
            child: RiveAnimation.asset(
              'assets/animations/cyber_bg.riv',
              fit: BoxFit.cover,
            ),
          ),
          // طبقة داكنة شفافة
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.6),
            ),
          ),
          // المحتوى
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() => AvatarWidget(
                    avatarPath: authCtrl.isOwner.value ? 'assets/avatars/owner.riv' : 
                                  authCtrl.isProgrammer.value ? 'assets/avatars/programmer.riv' : 
                                  'assets/avatars/default.riv',
                    size: 120,
                    onTap: () {},
                  )),
                  const SizedBox(height: 30),
                  Text(
                    AppConstants.appName,
                    style: Get.textTheme.headlineMedium?.copyWith(
                      color: AppTheme.darkTheme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'نظام إدارة ملحقات الجوال المتكامل',
                    style: Get.textTheme.titleMedium?.copyWith(
                      color: Colors.white70,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 40),
                  TextField(
                    controller: emailCtrl,
                    decoration: InputDecoration(
                      labelText: 'البريد الإلكتروني',
                      prefixIcon: Icon(Icons.email, color: AppTheme.darkTheme.colorScheme.secondary),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: passCtrl,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
                      prefixIcon: Icon(Icons.lock, color: AppTheme.darkTheme.colorScheme.secondary),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 30),
                  Obx(() => authCtrl.isLoading.value
                      ? CircularProgressIndicator(color: AppTheme.darkTheme.colorScheme.secondary)
                      : ElevatedButton(
                          onPressed: () async {
                            await authCtrl.signInWithEmail(emailCtrl.text, passCtrl.text);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
                            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'تسجيل الدخول',
                            style: Get.textTheme.titleMedium?.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
