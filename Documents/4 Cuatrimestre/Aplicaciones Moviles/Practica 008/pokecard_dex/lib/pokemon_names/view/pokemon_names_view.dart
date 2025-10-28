import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/view/cards_view.dart';
import 'package:pokecard_dex/pokemon_names/bloc/pokemon_names_bloc.dart';
import 'package:pokecard_dex/pokemon_names/data/repositories/pokemon_names_repository_impl.dart';

class PokemonNamesPage extends StatelessWidget {
  const PokemonNamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PokemonNamesBloc(
        pokemonNamesRepository: PokemonNamesRepositoryImpl(),
      )..add(PokemonNamesFetched()),
      child: const PokemonNamesView(),
    );
  }
}

class PokemonNamesView extends StatelessWidget {
  const PokemonNamesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon Names')),
      body: BlocBuilder<PokemonNamesBloc, PokemonNamesState>(
        builder: (context, state) {
          switch (state.status) {
            case PokemonNamesStatus.failure:
              return const Center(child: Text('Failed to fetch names'));
            case PokemonNamesStatus.success:
              if (state.names.isEmpty) {
                return const Center(child: Text('No names'));
              }
              return ListView.builder(
                itemBuilder: (BuildContext context, int index) {
                  return ListTile(
                    title: Text(state.names[index]),
                    onTap: () {
                      unawaited(
                        Navigator.of(context).push<void>(
                          MaterialPageRoute(
                            builder: (context) =>
                                CardsPage(pokemonName: state.names[index]),
                          ),
                        ),
                      );
                    },
                  );
                },
                itemCount: state.names.length,
              );
            case PokemonNamesStatus.initial:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
