import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/book.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._internal();

  static final FavoritesService instance = FavoritesService._internal();
  static const String _storageKey = 'biblioteca_ads_favorites';

  final List<Book> _favorites = <Book>[];
  bool _loaded = false;

  List<Book> get favorites => List.unmodifiable(_favorites);

  Future<void> load() async {
    if (_loaded) return;

    final preferences = await SharedPreferences.getInstance();
    final savedItems = preferences.getStringList(_storageKey) ?? <String>[];

    _favorites
      ..clear()
      ..addAll(
        savedItems.map((item) => Book.fromJson(jsonDecode(item) as Map<String, dynamic>)),
      );

    _loaded = true;
    notifyListeners();
  }

  bool isFavorite(Book book) {
    return _favorites.any((item) => item.key == book.key);
  }

  Future<void> toggle(Book book) async {
    await load();

    if (isFavorite(book)) {
      _favorites.removeWhere((item) => item.key == book.key);
    } else {
      _favorites.insert(0, book);
    }

    await _save();
    notifyListeners();
  }

  Future<void> clear() async {
    await load();
    _favorites.clear();
    await _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final preferences = await SharedPreferences.getInstance();
    final encodedItems = _favorites.map((book) => jsonEncode(book.toJson())).toList();
    await preferences.setStringList(_storageKey, encodedItems);
  }
}
