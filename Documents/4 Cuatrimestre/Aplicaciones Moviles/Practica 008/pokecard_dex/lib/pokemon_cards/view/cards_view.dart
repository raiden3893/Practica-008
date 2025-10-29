import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/view/card_detail_view.dart';
import 'package:pokecard_dex/pokemon_cards/widgets/bottom_loader.dart';
import 'package:pokecard_dex/pokemon_cards/widgets/card_list_item.dart';
import 'package:pokecard_dex/pokemon_names/bloc/pokemon_names_bloc.dart';

class CardsPage extends StatelessWidget {
  const CardsPage({this.pokemonName, this.type, super.key});

  final String? pokemonName;
  final String? type;

  @override
  Widget build(BuildContext context) {
    context.read<PokemonCardBloc>().add(CardsFetched(name: pokemonName, type: type));
    return CardsView(
      title: pokemonName ?? type ?? 'PokéCard Dex',
      name: pokemonName,
      type: type,
    );
  }
}

class CardsView extends StatefulWidget {
  const CardsView({required this.title, this.name, this.type, super.key});

  final String title;
  final String? name;
  final String? type;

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
      appBar: AppBar(title: Text(widget.title)),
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
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<PokemonCardBloc>().add(CardsRefreshed(name: widget.name, type: widget.type));
          context.read<PokemonNamesBloc>().add(const PokemonNamesFetched());
        },
        child: const Icon(Icons.refresh),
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
      context.read<PokemonCardBloc>().add(
        CardsFetched(name: widget.name, type: widget.type),
      );
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    return currentScroll >= (maxScroll * 0.9);
  }
}
