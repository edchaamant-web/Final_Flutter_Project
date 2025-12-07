import 'package:flutter/material.dart';
import 'LibraryPage.dart';
import 'MyBooksPage.dart';
import 'SettingsPage.dart';
import 'LoginPage.dart';

class HomeNavigator extends StatefulWidget {
  const HomeNavigator({super.key});

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  int _currentIndex = 0;

  // نستخدم Getter لإنشاء صفحات جديدة عند الحاجة لضمان تحديث صفحة MyBooksPage
  List<Widget> get _pages => [
    const LibraryPage(),
    const MyBooksPage(), // سيتم إعادة إنشائها عند كل مرة نختارها
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _getTitle(_currentIndex),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.brown,
        actions: [
          PopupMenuButton<String>(
            color: const Color.fromARGB(255, 173, 147, 137),
            onSelected: (value) {
              if (value == 'logout') {
                // هنا نعيد المستخدم إلى صفحة تسجيل الدخول
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const Loginpage()),
                  (route) => false,
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'logout',
                child: Text(
                  'تسجيل الخروج',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),

      body: _pages[_currentIndex], // نعرض الصفحة الحالية
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFFAEBE5),
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // تغيير الصفحة وإعادة بناء الـ body
          });
        },
        selectedItemColor: Colors.brown[800],
        unselectedItemColor: const Color.fromARGB(255, 131, 131, 131),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'المكتبة',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'كتبي'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'الإعدادات',
          ),
        ],
      ),
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'المكتبة';
      case 1:
        return 'كتبي';
      case 2:
        return 'الإعدادات';
      default:
        return '';
    }
  }
}
