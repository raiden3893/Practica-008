import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/view/cards_view.dart';
import 'package:pokecard_dex/pokemon_names/bloc/pokemon_names_bloc.dart';

class PokemonNamesPage extends StatelessWidget {
  const PokemonNamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PokemonNamesView();
  }
}

class PokemonNamesView extends StatefulWidget {
  const PokemonNamesView({super.key});

  @override
  State<PokemonNamesView> createState() => _PokemonNamesViewState();
}

class _PokemonNamesViewState extends State<PokemonNamesView> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      context.read<PokemonNamesBloc>().add(
        PokemonNamesFetched(query: _searchController.text),
      );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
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
            BlocBuilder<PokemonNamesBloc, PokemonNamesState>(
              builder: (context, state) {
                if (state.status == PokemonNamesStatus.failure) {
                  return const Center(child: Text('Failed to fetch names'));
                }
                if (state.filteredNames.isEmpty && state.status != PokemonNamesStatus.loading) {
                  return const Center(child: Text('No names'));
                }
                return Stack(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollablePhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          title: Text(state.filteredNames[index]),
                          onTap: () {
                            unawaited(
                              Navigator.of(context).push<void>(
                                MaterialPageRoute(
                                  builder: (context) => CardsPage(
                                    pokemonName: state.filteredNames[index],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      itemCount: state.filteredNames.length,
                    ),
                    if (state.status == PokemonNamesStatus.loading) ...[
                      const Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}