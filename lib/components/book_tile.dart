import 'package:flutter/material.dart';

import 'package:mazra3a/data/models/bookModel.dart';

class BookTile extends StatelessWidget {
  final BookModel book;
  final VoidCallback onTap;

  const BookTile({super.key, required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        book.image,
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
      title: Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(book.authors),
      onTap: onTap,
    );
  }
}
