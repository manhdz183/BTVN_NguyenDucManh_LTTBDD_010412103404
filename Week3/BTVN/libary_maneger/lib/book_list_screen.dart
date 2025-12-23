import 'package:flutter/material.dart';
import 'book.dart';

class BookListScreen extends StatelessWidget {
  final List<Book> books;

  const BookListScreen({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListView(
          children: books.map((book) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0,2))],
              ),
              child: ListTile(
                title: Text(book.title),
                trailing: Text(
                  book.isBorrowed ? "Đã mượn bởi ${book.borrowedBy}" : "Còn",
                  style: TextStyle(
                    color: book.isBorrowed ? Colors.red : Colors.green,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
