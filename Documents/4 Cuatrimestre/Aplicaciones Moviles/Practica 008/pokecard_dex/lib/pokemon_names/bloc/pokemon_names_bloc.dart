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
    if (state.allNames.isEmpty) {
      emit(state.copyWith(status: PokemonNamesStatus.loading));
      try {
        final allNames = await _pokemonCardRepository.getAllPokemonNames();
        emit(state.copyWith(status: PokemonNamesStatus.success, allNames: allNames));
      } catch (e) {
        emit(state.copyWith(status: PokemonNamesStatus.failure));
        return;
      }
    }

    final query = event.query?.toLowerCase() ?? '';
    final filteredNames = state.allNames.where(
      (name) => name.toLowerCase().contains(query),
    ).toList();

    emit(state.copyWith(status: PokemonNamesStatus.success, filteredNames: filteredNames));
  }
}
