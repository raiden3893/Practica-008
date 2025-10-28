import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_names/domain/repositories/pokemon_names_repository.dart';

part 'pokemon_names_event.dart';
part 'pokemon_names_state.dart';

class PokemonNamesBloc extends Bloc<PokemonNamesEvent, PokemonNamesState> {
  PokemonNamesBloc({required PokemonNamesRepository pokemonNamesRepository})
      : _pokemonNamesRepository = pokemonNamesRepository,
        super(const PokemonNamesState()) {
    on<PokemonNamesFetched>(_onPokemonNamesFetched);
  }

  final PokemonNamesRepository _pokemonNamesRepository;

  Future<void> _onPokemonNamesFetched(
    PokemonNamesFetched event,
    Emitter<PokemonNamesState> emit,
  ) async {
    try {
      final names = await _pokemonNamesRepository.getPokemonNames();
      emit(state.copyWith(status: PokemonNamesStatus.success, names: names));
    } catch (e) {
      emit(state.copyWith(status: PokemonNamesStatus.failure));
    }
  }
}
