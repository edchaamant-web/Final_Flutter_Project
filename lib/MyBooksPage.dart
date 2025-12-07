import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'BookDetailsPage.dart';
import 'books_data.dart';

class MyBooksPage extends StatefulWidget {
  const MyBooksPage({super.key});

  @override
  State<MyBooksPage> createState() => _MyBooksPageState();
}

class _MyBooksPageState extends State<MyBooksPage> {
  List<int> myBooksIndexes = [];

  @override
  void initState() {
    super.initState();
    _loadMyBooks();
  }

  Future<void> _loadMyBooks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> storedIndexes = prefs.getStringList('myBooks') ?? [];
    setState(() {
      myBooksIndexes = storedIndexes.map((e) => int.parse(e)).toList();
    });
  }

  Future<void> _deleteBook(int index) async {
    final prefs = await SharedPreferences.getInstance();

    // حذف الكتاب من القائمة
    myBooksIndexes.removeAt(index);

    // تحديث SharedPreferences
    List<String> updatedList = myBooksIndexes.map((e) => e.toString()).toList();
    await prefs.setStringList('myBooks', updatedList);

    // تحديث الواجهة
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (myBooksIndexes.isEmpty) {
      return const Center(
        child: Text(
          'لم تقم بإضافة أي كتاب بعد',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: myBooksIndexes.length,
      itemBuilder: (context, index) {
        final bookIndex = myBooksIndexes[index];
        final book = books[bookIndex];

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                book['imageUrl'],
                width: 50,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              book['title'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('الكاتب: ${book['author']}'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BookDetailsPage(bookIndex: bookIndex),
                ),
              );
            },

            // زر الحذف
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.brown),
              onPressed: () {
                _deleteBook(index);
              },
            ),
          ),
        );
      },
    );
  }
}
