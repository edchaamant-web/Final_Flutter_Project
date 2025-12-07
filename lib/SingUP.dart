import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'HomeNavigator.dart';
import 'LoginPage.dart';

class SingUP extends StatefulWidget {
  const SingUP({super.key});

  @override
  State<SingUP> createState() => _SingUPState();
}

class _SingUPState extends State<SingUP> {
  final TextEditingController _usernameController = TextEditingController();

  // دالة لإنشاء الحساب
  Future<void> createAccount() async {
    String username = _usernameController.text.trim();

    if (username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى إدخال اسم المستخدم'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    // استرجاع قائمة المستخدمين أو إنشاء قائمة جديدة
    List<String> users = prefs.getStringList('users') ?? [];

    if (users.contains(username)) {
      // المستخدم موجود بالفعل
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('اسم المستخدم موجود بالفعل'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // عرض رسالة التحذير قبل إنشاء الحساب ومسح البيانات
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("تحذير مهم"),
          content: const Text(
            "إنشاء حساب جديد سيؤدي إلى حذف جميع البيانات المخزنة مسبقًا، "
            "بما في ذلك الحساب الحالي. هل تريد المتابعة؟",
          ),
          actions: [
            TextButton(
              child: const Text("إلغاء"),
              onPressed: () {
                Navigator.pop(context, false); // المستخدم ألغى العملية
              },
            ),
            TextButton(
              child: const Text("متابعة"),
              onPressed: () {
                Navigator.pop(context, true); // المستخدم وافق
              },
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    await prefs.clear();
    users.add(username);
    await prefs.setStringList('users', users);

    // حفظ حالة تسجيل الدخول
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('username', username);

    // الانتقال مباشرة إلى HomeNavigator
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeNavigator()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAEBE5),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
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
              const SizedBox(height: 30),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'اسم المستخدم الجديد',
                  labelStyle: TextStyle(color: Colors.brown[700]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.brown[800]!, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: createAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown[700],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'إنشاء الحساب',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const Loginpage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown[700],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'العودة إلى تسجيل الدخول',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
