import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.selectedIndex,
    required this.onSelectTab,
    required this.onShowAbout,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onShowAbout;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: colorScheme.primaryContainer,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: colorScheme.primary,
                    child: Icon(
                      Icons.menu_book_rounded,
                      color: colorScheme.onPrimary,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Biblioteca ADS',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Projeto final de Sistemas Móveis',
                    style: TextStyle(color: colorScheme.onPrimaryContainer.withOpacity(0.75)),
                  ),
                ],
              ),
            ),
            _DrawerItem(
              selected: selectedIndex == 0,
              icon: Icons.home_rounded,
              label: 'Início',
              onTap: () => onSelectTab(0),
            ),
            _DrawerItem(
              selected: selectedIndex == 1,
              icon: Icons.search_rounded,
              label: 'Buscar livros',
              onTap: () => onSelectTab(1),
            ),
            _DrawerItem(
              selected: selectedIndex == 2,
              icon: Icons.favorite_rounded,
              label: 'Favoritos',
              onTap: () => onSelectTab(2),
            ),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.info_outline_rounded),
              title: const Text('Sobre o app'),
              onTap: onShowAbout,
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.selected,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selected: selected,
      leading: Icon(icon),
      title: Text(label),
      onTap: onTap,
    );
  }
}
