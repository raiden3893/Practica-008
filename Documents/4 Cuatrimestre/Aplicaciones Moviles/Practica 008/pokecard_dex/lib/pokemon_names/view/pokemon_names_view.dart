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

class PokemonNamesView extends StatefulWidget {
  const PokemonNamesView({super.key});

  @override
  State<PokemonNamesView> createState() => _PokemonNamesViewState();
}

class _PokemonNamesViewState extends State<PokemonNamesView> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokémon Names'),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text('Types'),
            ),
            ListTile(
              title: const Text('Fire'),
              onTap: () {
                unawaited(
                  Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (context) => const CardsPage(type: 'Fire'),
                    ),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Water'),
              onTap: () {
                unawaited(
                  Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (context) => const CardsPage(type: 'Water'),
                    ),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Lightning'),
              onTap: () {
                unawaited(
                  Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (context) => const CardsPage(type: 'Lightning'),
                    ),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Darkness'),
              onTap: () {
                unawaited(
                  Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (context) => const CardsPage(type: 'Darkness'),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  labelText: 'Search',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height -
                  AppBar().preferredSize.height -
                  MediaQuery.of(context).padding.top -
                  kToolbarHeight - // Height of the search bar
                  80, // Some extra padding
              child: BlocBuilder<PokemonNamesBloc, PokemonNamesState>(
                builder: (context, state) {
                  switch (state.status) {
                    case PokemonNamesStatus.failure:
                      return const Center(child: Text('Failed to fetch names'));
                    case PokemonNamesStatus.success:
                      if (state.names.isEmpty) {
                        return const Center(child: Text('No names'));
                      }
                      final filteredNames = state.names
                          .where((name) =>
                              name.toLowerCase().contains(_query.toLowerCase()))
                          .toList();
                      return ListView.builder(
                        itemBuilder: (BuildContext context, int index) {
                          return ListTile(
                            title: Text(filteredNames[index]),
                            onTap: () {
                              unawaited(
                                Navigator.of(context).push<void>(
                                  MaterialPageRoute(
                                    builder: (context) => CardsPage(
                                      pokemonName: filteredNames[index],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        itemCount: filteredNames.length,
                      );
                    case PokemonNamesStatus.initial:
                      return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
