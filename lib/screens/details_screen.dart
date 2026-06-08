import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/book.dart';
import '../services/favorites_service.dart';
import '../widgets/fade_in_widget.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({
    super.key,
    required this.book,
  });

  final Book book;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final FavoritesService _favoritesService = FavoritesService.instance;
  final NumberFormat _numberFormat = NumberFormat.decimalPattern('pt_BR');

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

  Future<void> _toggleFavorite() async {
    await _favoritesService.toggle(widget.book);

    if (!mounted) return;
    final isFavorite = _favoritesService.isFavorite(widget.book);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isFavorite ? 'Livro adicionado aos favoritos.' : 'Livro removido dos favoritos.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final isFavorite = _favoritesService.isFavorite(book);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes'),
        actions: <Widget>[
          IconButton(
            tooltip: isFavorite ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
            icon: Icon(isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: <Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 30),
            color: colorScheme.primaryContainer,
            child: FadeInWidget(
              child: Column(
                children: <Widget>[
                  Hero(
                    tag: 'cover-${book.key}',
                    child: _BookCover(book: book, size: 164),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    book.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onPrimaryContainer,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.authorText,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onPrimaryContainer.withOpacity(0.8),
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _InfoSection(
            title: 'Informações do livro',
            children: <Widget>[
              _InfoTile(
                icon: Icons.calendar_month_rounded,
                label: 'Primeira publicação',
                value: book.yearText,
              ),
              _InfoTile(
                icon: Icons.library_books_rounded,
                label: 'Edições registradas',
                value: _numberFormat.format(book.editionCount),
              ),
              _InfoTile(
                icon: Icons.category_rounded,
                label: 'Categorias',
                value: book.subjectText,
              ),
            ],
          ),
          _InfoSection(
            title: 'Como usar no estudo',
            children: const <Widget>[
              _InfoTile(
                icon: Icons.check_circle_outline_rounded,
                label: 'Dica',
                value: 'Salve livros importantes e use a busca para comparar temas de programação, UX, banco de dados e engenharia de software.',
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: FilledButton.icon(
              onPressed: _toggleFavorite,
              icon: Icon(isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded),
              label: Text(isFavorite ? 'Remover dos favoritos' : 'Adicionar aos favoritos'),
            ),
          ),
        ],
      ),
    );
  }
}

class _BookCover extends StatelessWidget {
  const _BookCover({
    required this.book,
    required this.size,
  });

  final Book book;
  final double size;

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      width: size,
      height: size * 1.42,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.menu_book_rounded,
        size: 54,
        color: Theme.of(context).colorScheme.primary,
      ),
    );

    if (book.coverUrl.isEmpty) return placeholder;

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.network(
        book.coverUrl,
        width: size,
        height: size * 1.42,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => placeholder,
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 22, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 4),
                Text(value),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
