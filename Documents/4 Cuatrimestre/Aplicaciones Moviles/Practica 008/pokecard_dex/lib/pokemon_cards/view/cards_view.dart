import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/data/repositories/pokemon_card_repository_impl.dart';
import 'package:pokecard_dex/pokemon_cards/view/card_detail_view.dart';
import 'package:pokecard_dex/pokemon_cards/widgets/bottom_loader.dart';
import 'package:pokecard_dex/pokemon_cards/widgets/card_list_item.dart';

class CardsPage extends StatelessWidget {
  const CardsPage({required this.pokemonName, super.key});

  final String pokemonName;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PokemonCardBloc(
        pokemonCardRepository: PokemonCardRepositoryImpl(),
      )..add(CardsFetched(name: pokemonName)),
      child: CardsView(pokemonName: pokemonName),
    );
  }
}

class CardsView extends StatefulWidget {
  const CardsView({required this.pokemonName, super.key});

  final String pokemonName;

  @override
  State<CardsView> createState() => _CardsViewState();
}

class _CardsViewState extends State<CardsView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pokemonName)),
      body: BlocBuilder<PokemonCardBloc, PokemonCardState>(
        builder: (context, state) {
          switch (state.status) {
            case PokemonCardStatus.failure:
              return const Center(child: Text('Fallo al obtener las cartas'));
            case PokemonCardStatus.success:
              if (state.cards.isEmpty) {
                return const Center(child: Text('No se encontraron cartas'));
              }
              return ListView.builder(
                controller: _scrollController,
                itemCount: state.hasReachedMax
                    ? state.cards.length
                    : state.cards.length + 1,
                itemBuilder: (BuildContext context, int index) {
                  return index >= state.cards.length
                      ? const BottomLoader()
                      : GestureDetector(
                          onTap: () => Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (context) =>
                                  CardDetailPage(card: state.cards[index]),
                            ),
                          ),
                          child: CardListItem(card: state.cards[index]),
                        );
                },
              );
            case PokemonCardStatus.initial:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context
          .read<PokemonCardBloc>()
          .add(CardsFetched(name: widget.pokemonName));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    return currentScroll >= (maxScroll * 0.9);
  }
}
