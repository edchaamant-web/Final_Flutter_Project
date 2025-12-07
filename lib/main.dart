import 'package:flutter/material.dart';
import 'package:mylibraryapp/LoginPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primaryColor: Color(0xFF795548),
        scaffoldBackgroundColor: const Color(0xFFFAEBE5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF795548),
          titleTextStyle: TextStyle(
            fontSize: 27, // الحجم الجديد للعنوان
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          centerTitle: true, // لجعل العنوان في الوسط إذا أردت
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF795548),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.brown,
          ),
          floatingLabelStyle: TextStyle(
            color: Color(0xFF5D4037),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF795548), width: 2),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF5D4037), width: 2.5),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      ),

      home: const Loginpage(),
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
    );
  }
}
