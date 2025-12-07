import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'LoginPage.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkTheme = false;
  bool notificationsEnabled = true;
  String appLanguage = 'العربية';

  // تغيير الثيم
  void toggleTheme(bool value) {
    setState(() {
      isDarkTheme = value;
    });
    // يمكنك حفظ الحالة في SharedPreferences إذا أردت
  }

  // تغيير حالة الإشعارات
  void toggleNotifications(bool value) {
    setState(() {
      notificationsEnabled = value;
    });
  }

  // تغيير لغة التطبيق
  void changeLanguage(String? value) {
    if (value != null) {
      setState(() {
        appLanguage = value;
      });
    }
  }

  // مسح بيانات الحساب والعودة لتسجيل الدخول
  Future<void> clearAccount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const Loginpage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.brightness_6, color: Colors.brown),
            title: const Text(
              'نوع الثيم',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Switch(
              value: isDarkTheme,
              onChanged: toggleTheme,
              activeColor: Colors.brown,
              activeTrackColor: Colors.brown[200],
            ),
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.notifications, color: Colors.blue),
            title: const Text(
              'الإشعارات',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Switch(
              value: notificationsEnabled,
              onChanged: toggleNotifications,
              activeColor: Colors.brown,
              activeTrackColor: Colors.brown[200],
            ),
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.language, color: Colors.green),
            title: const Text(
              'لغة التطبيق',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: DropdownButton<String>(
              value: appLanguage,
              items: const [
                DropdownMenuItem(value: 'العربية', child: Text('العربية')),
                DropdownMenuItem(value: 'English', child: Text('English')),
              ],
              onChanged: changeLanguage,
            ),
          ),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text(
              'مسح الحساب',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            onTap: clearAccount,
          ),
        ],
      ),
    );
  }
}
