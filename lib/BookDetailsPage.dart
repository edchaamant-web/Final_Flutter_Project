import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'books_data.dart';

class BookDetailsPage extends StatefulWidget {
  final int bookIndex; // نخزن index الكتاب فقط

  const BookDetailsPage({super.key, required this.bookIndex});

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  Future<void> addToMyBooks() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> myBooksIndexes = prefs.getStringList('myBooks') ?? [];

    String indexStr = widget.bookIndex.toString();

    if (!myBooksIndexes.contains(indexStr)) {
      myBooksIndexes.add(indexStr);
      await prefs.setStringList('myBooks', myBooksIndexes);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تمت إضافة الكتاب إلى كتبي')),
      );

      // رجع قيمة true للصفحة السابقة لتحديث قائمة كتبي فورًا
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('هذا الكتاب موجود بالفعل في كتبي')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final book = books[widget.bookIndex];

    return Scaffold(
      appBar: AppBar(title: Text(book['title']), backgroundColor: Colors.brown),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  book['imageUrl'],
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              book['title'],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'الكاتب: ${book['author']}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'سنة النشر: ${book['year']}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'التقييم: ${book['rating']} ⭐',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'النوع: ${book['category']}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'ملخص الكتاب:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(book['summary'], style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            Center(
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: addToMyBooks,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'أضف إلى كتبي',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
