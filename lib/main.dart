import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:rick_and_morty/blocs/character_bloc.dart';
import 'package:rick_and_morty/blocs/character_event.dart';
import 'package:rick_and_morty/blocs/favorites_bloc.dart';
import 'package:rick_and_morty/generated/l10n.dart';
import 'package:rick_and_morty/models/character_model.dart';
import 'package:rick_and_morty/repositories/favorites_repository.dart';
import 'package:rick_and_morty/services/api_service.dart';
import 'package:rick_and_morty/services/error_mapper.dart';
import 'package:rick_and_morty/theme/theme.dart';
import 'package:rick_and_morty/widgets/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(CharacterModelAdapter());
  await Hive.openBox<CharacterModel>('favorites');
  await Hive.openBox<CharacterModel>('characters');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              FavoritesBloc(FavoritesRepository())..add(LoadFavorites()),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        title: 'Citadel DB',
        themeMode: ThemeMode.dark,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.brightGreen),
          bottomNavigationBarTheme: AppBottomNavigationTheme.darkTheme,
        ),
        home: const CharactersWrapper(),
      ),
    );
  }
}

class CharactersWrapper extends StatelessWidget {
  const CharactersWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return BlocProvider(
      create: (_) =>
          CharactersBloc(ApiService(errorMapper: ErrorMapper(l10n)))
            ..add(const LoadCharacters(1)),
      child: const MainScreen(),
    );
  }
}
