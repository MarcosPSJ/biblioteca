import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/book.dart';

class BookApiService {
  BookApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Book>> searchBooks(String query) async {
    final sanitizedQuery = query.trim();
    if (sanitizedQuery.isEmpty) return <Book>[];

    final uri = Uri.https('openlibrary.org', '/search.json', {
      'q': sanitizedQuery,
      'limit': '20',
      'fields': 'key,title,author_name,first_publish_year,cover_i,subject,edition_count',
    });

    final response = await _client.get(uri).timeout(const Duration(seconds: 12));

    if (response.statusCode != 200) {
      throw Exception('Falha ao buscar livros. Código HTTP: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final docs = decoded['docs'];

    if (docs is! List) {
      return <Book>[];
    }

    return docs
        .whereType<Map<String, dynamic>>()
        .map(Book.fromOpenLibrary)
        .where((book) => book.title.trim().isNotEmpty)
        .toList();
  }

  Future<List<Book>> popularBooks() {
    return searchBooks('flutter mobile programming software engineering');
  }
}
