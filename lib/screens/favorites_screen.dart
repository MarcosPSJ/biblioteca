import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/favorites_service.dart';
import '../widgets/book_card.dart';
import '../widgets/empty_state.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({
    super.key,
    required this.onOpenBook,
  });

  final ValueChanged<Book> onOpenBook;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesService _favoritesService = FavoritesService.instance;

  @override
  void initState() {
    super.initState();
    _favoritesService.addListener(_refresh);
    _favoritesService.load();
  }

  @override
  void dispose() {
    _favoritesService.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  Future<void> _clearFavorites() async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Limpar favoritos?'),
          content: const Text('Essa ação remove todos os livros salvos neste aparelho.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Limpar'),
            ),
          ],
        );
      },
    );

    if (shouldClear == true) {
      await _favoritesService.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final favorites = _favoritesService.favorites;

    if (favorites.isEmpty) {
      return const EmptyState(
        icon: Icons.favorite_border_rounded,
        title: 'Nenhum favorito ainda',
        message: 'Toque no coração de um livro para salvar suas referências de estudo.',
      );
    }

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${favorites.length} livro(s) salvo(s)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              TextButton.icon(
                onPressed: _clearFavorites,
                icon: const Icon(Icons.delete_outline_rounded),
                label: const Text('Limpar'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 24),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final book = favorites[index];
              return BookCard(
                book: book,
                onTap: () => widget.onOpenBook(book),
              );
            },
          ),
        ),
      ],
    );
  }
}
