part of 'pokemon_names_bloc.dart';

enum PokemonNamesStatus { initial, success, failure }

class PokemonNamesState extends Equatable {
  const PokemonNamesState({
    this.status = PokemonNamesStatus.initial,
    this.names = const <String>[],
  });

  final PokemonNamesStatus status;
  final List<String> names;

  PokemonNamesState copyWith({
    PokemonNamesStatus? status,
    List<String>? names,
  }) {
    return PokemonNamesState(
      status: status ?? this.status,
      names: names ?? this.names,
    );
  }

  @override
  List<Object> get props => [status, names];
}
