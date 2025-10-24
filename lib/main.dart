import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpsons/common/ui/theme/theme.dart';
import 'package:simpsons/shared/presentation/providers/app_provider.dart';
import 'package:simpsons/shared/presentation/screens/menu_screen.dart';

import 'features/characters/presentation/provider/character_provider.dart';
import 'features/episodes/presentation/provider/episode_provider.dart';
import 'features/locations/presentation/provider/location_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharacterProvider() ),
        ChangeNotifierProvider(create: (_) => AppProvider() ),
        ChangeNotifierProvider(create: (_) => EpisodeProvider() ),
        ChangeNotifierProvider(create: (_) => LocationProvider() )
      ],
      child: MaterialApp(
        title: 'Simpsons App',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const MenuScreen()
      ),
    );
  }
}
