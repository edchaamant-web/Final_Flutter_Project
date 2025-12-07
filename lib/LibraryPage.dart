import 'package:flutter/material.dart';
import 'books_data.dart';
import 'BookDetailsPage.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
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
                  width: 60,
                  height: 500,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                book['title'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('الكاتب: ${book['author']}'),
                  Text('سنة النشر: ${book['year']}'),
                  Text('التقييم: ${book['rating']} ⭐'),
                  Text('النوع: ${book['category']}'),
                ],
              ),
              isThreeLine: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookDetailsPage(bookIndex: index),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
