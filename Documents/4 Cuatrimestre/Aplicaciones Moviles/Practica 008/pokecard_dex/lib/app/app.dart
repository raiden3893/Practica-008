import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/l10n/l10n.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/data/repositories/pokemon_card_repository_impl.dart';
import 'package:pokecard_dex/pokemon_names/bloc/pokemon_names_bloc.dart';
import 'package:pokecard_dex/pokemon_names/view/pokemon_names_view.dart';

export 'view/app.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemonCardRepository = PokemonCardRepositoryImpl();

    return MultiBlocProvider(
      providers: [
        BlocProvider<PokemonCardBloc>(
          create: (context) => PokemonCardBloc(
            pokemonCardRepository: pokemonCardRepository,
          ),
        ),
        BlocProvider<PokemonNamesBloc>(
          create: (context) => PokemonNamesBloc(
            pokemonCardRepository: pokemonCardRepository,
          )..add(const PokemonNamesFetched()),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData(
          appBarTheme: AppBarTheme(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          useMaterial3: true,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const PokemonNamesPage(),
      ),
    );
  }
}
