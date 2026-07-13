import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pokeapitest/config/theme.dart';
import 'package:pokeapitest/view/pokedex_view.dart';
import 'package:provider/provider.dart';

import 'config/providers.dart';

void main() async {
  await dotenv.load();
  runApp(MultiProvider(providers: [...getProviderList], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokedex',
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      home: const PokedexPage(),
    );
  }
}
