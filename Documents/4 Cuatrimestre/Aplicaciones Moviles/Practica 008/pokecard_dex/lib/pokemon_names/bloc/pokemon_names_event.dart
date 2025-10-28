part of 'pokemon_names_bloc.dart';

abstract class PokemonNamesEvent extends Equatable {
  const PokemonNamesEvent();

  @override
  List<Object?> get props => [];
}

class PokemonNamesFetched extends PokemonNamesEvent {
  const PokemonNamesFetched({this.query});

  final String? query;

  @override
  List<Object?> get props => [query];
}
