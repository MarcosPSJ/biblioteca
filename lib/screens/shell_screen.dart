import 'package:flutter/material.dart';

import '../models/book.dart';
import '../widgets/app_drawer.dart';
import 'details_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _screens = <Widget>[
    HomeScreen(onOpenBook: _openBook),
    SearchScreen(onOpenBook: _openBook, initialQuery: 'desenvolvimento mobile'),
    FavoritesScreen(onOpenBook: _openBook),
  ];

  final List<String> _titles = const <String>[
    'Biblioteca ADS',
    'Buscar livros',
    'Favoritos',
  ];

  void _changeTab(int index) {
    setState(() => _selectedIndex = index);
  }

  void _openBook(Book book) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailsScreen(book: book),
      ),
    );
  }

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'Biblioteca ADS',
      applicationVersion: '1.0.0',
      applicationIcon: Icon(
        Icons.menu_book_rounded,
        color: Theme.of(context).colorScheme.primary,
      ),
      children: const <Widget>[
        Text(
          'Aplicativo Flutter que consulta a API REST Open Library, permite buscar livros, visualizar detalhes e salvar favoritos localmente.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      drawer: AppDrawer(
        selectedIndex: _selectedIndex,
        onSelectTab: (index) {
          Navigator.of(context).pop();
          _changeTab(index);
        },
        onShowAbout: () {
          Navigator.of(context).pop();
          _showAbout();
        },
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
          child: _screens[_selectedIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _changeTab,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Buscar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_rounded),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}
