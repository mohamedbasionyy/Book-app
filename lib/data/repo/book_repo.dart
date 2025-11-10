import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mazra3a/data/models/bookModel.dart';

class BookRepo {
  final String _baseUrl = 'https://www.googleapis.com/books/v1/volumes';

  Future<List<BookModel>> fetchBooks(String query) async {
    try {
      final url = Uri.parse("$_baseUrl?q=$query");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List items = data['items'] ?? [];
        return items.map((item) => BookModel.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load books: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception("Error fetching books: $e");
    }
  }
}
