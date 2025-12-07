import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'HomeNavigator.dart';
import 'SingUP.dart';

class SplashScreen extends StatefulWidget {
  final String username; // اسم المستخدم المرسل من صفحة تسجيل الدخول

  const SplashScreen({super.key, required this.username});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkUser();
  }

  Future<void> _checkUser() async {
    await Future.delayed(const Duration(seconds: 3)); // محاكاة تحميل

    final prefs = await SharedPreferences.getInstance();
    List<String> users = prefs.getStringList('users') ?? [];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (users.contains(widget.username)) {
        // المستخدم موجود → المكتبة
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeNavigator()),
        );
      } else {
        // المستخدم غير موجود → إنشاء حساب
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const SingUP()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAEBE5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/0001.png',
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
