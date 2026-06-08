import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/book_api_service.dart';
import '../widgets/book_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/fade_in_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.onOpenBook,
    required this.initialQuery,
  });

  final ValueChanged<Book> onOpenBook;
  final String initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final BookApiService _apiService = BookApiService();
  late final TextEditingController _controller;

  bool _isLoading = false;
  String? _errorMessage;
  List<Book> _results = <Book>[];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
    _search(widget.initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    final sanitizedQuery = query.trim();
    if (sanitizedQuery.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final books = await _apiService.searchBooks(sanitizedQuery);
      if (!mounted) return;
      setState(() => _results = books);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Não foi possível consultar a API. Tente outra busca.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        FadeInWidget(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Digite um tema, autor ou tecnologia',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: IconButton(
                  tooltip: 'Buscar',
                  icon: const Icon(Icons.arrow_forward_rounded),
                  onPressed: () => _search(_controller.text),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onSubmitted: _search,
            ),
          ),
        ),
        if (_isLoading) const LinearProgressIndicator(),
        Expanded(
          child: _buildContent(),
        ),
      ],
    );
  }

  Widget _buildContent() {
    if (_errorMessage != null) {
      return EmptyState(
        icon: Icons.cloud_off_rounded,
        title: 'Erro na busca',
        message: _errorMessage!,
        actionLabel: 'Buscar novamente',
        onAction: () => _search(_controller.text),
      );
    }

    if (!_isLoading && _results.isEmpty) {
      return const EmptyState(
        icon: Icons.manage_search_rounded,
        title: 'Nenhum livro encontrado',
        message: 'Pesquise por temas como Flutter, algoritmos, UX, banco de dados ou engenharia de software.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 24),
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final book = _results[index];
        return BookCard(
          book: book,
          onTap: () => widget.onOpenBook(book),
        );
      },
    );
  }
}
