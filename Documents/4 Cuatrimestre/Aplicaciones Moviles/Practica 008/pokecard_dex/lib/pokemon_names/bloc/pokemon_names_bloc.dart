import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

part 'pokemon_names_event.dart';
part 'pokemon_names_state.dart';

class PokemonNamesBloc extends Bloc<PokemonNamesEvent, PokemonNamesState> {
  PokemonNamesBloc({required PokemonCardRepository pokemonCardRepository})
      : _pokemonCardRepository = pokemonCardRepository,
        super(const PokemonNamesState()) {
    on<PokemonNamesFetched>(_onPokemonNamesFetched);
  }

  final PokemonCardRepository _pokemonCardRepository;

  Future<void> _onPokemonNamesFetched(
    PokemonNamesFetched event,
    Emitter<PokemonNamesState> emit,
  ) async {
    try {
      final cards = await _pokemonCardRepository.getCards(
        page: 1,
        name: event.query,
        pageSize: 250, // Fetch a larger number to get more names
      );
      final names = cards.map((card) => card.name).toSet().toList();
      emit(state.copyWith(status: PokemonNamesStatus.success, names: names));
    } catch (e) {
      emit(state.copyWith(status: PokemonNamesStatus.failure));
    }
  }
}
