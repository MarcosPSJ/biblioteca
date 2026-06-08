import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/book_api_service.dart';
import '../widgets/book_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/fade_in_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onOpenBook,
  });

  final ValueChanged<Book> onOpenBook;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final BookApiService _apiService = BookApiService();
  late Future<List<Book>> _futureBooks;

  @override
  void initState() {
    super.initState();
    _futureBooks = _apiService.popularBooks();
  }

  void _reload() {
    setState(() {
      _futureBooks = _apiService.popularBooks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: FutureBuilder<List<Book>>(
        future: _futureBooks,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return EmptyState(
              icon: Icons.wifi_off_rounded,
              title: 'Não foi possível carregar os livros',
              message: 'Verifique sua conexão com a internet e tente novamente.',
              actionLabel: 'Tentar novamente',
              onAction: _reload,
            );
          }

          final books = snapshot.data ?? <Book>[];

          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: <Widget>[
              const SizedBox(height: 12),
              FadeInWidget(
                child: _HeaderCard(totalBooks: books.length),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: Text(
                  'Sugestões para estudantes de ADS',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              for (final book in books)
                BookCard(
                  book: book,
                  onTap: () => widget.onOpenBook(book),
                ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.totalBooks});

  final int totalBooks;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 32,
              backgroundColor: colorScheme.primary,
              child: Icon(
                Icons.auto_stories_rounded,
                color: colorScheme.onPrimary,
                size: 34,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Encontre referências para estudar programação mobile.',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$totalBooks livros carregados pela API REST.',
                    style: TextStyle(color: colorScheme.onPrimaryContainer.withOpacity(0.75)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
