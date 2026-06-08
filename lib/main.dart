import 'package:flutter/material.dart';

import 'screens/shell_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BibliotecaAdsApp());
}

class BibliotecaAdsApp extends StatelessWidget {
  const BibliotecaAdsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1565C0),
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'Biblioteca ADS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
        ),
        // O cardTheme foi deixado fora para evitar incompatibilidade entre
        // versões diferentes do Flutter. Os Cards continuam funcionando
        // normalmente com o tema padrão do Material 3.
      ),
      home: const ShellScreen(),
    );
  }
}
