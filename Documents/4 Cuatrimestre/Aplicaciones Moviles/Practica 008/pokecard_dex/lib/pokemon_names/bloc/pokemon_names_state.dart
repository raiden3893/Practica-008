part of 'pokemon_names_bloc.dart';

enum PokemonNamesStatus { initial, loading, success, failure }

class PokemonNamesState extends Equatable {
  const PokemonNamesState({
    this.status = PokemonNamesStatus.initial,
    this.allNames = const <String>[],
    this.filteredNames = const <String>[],
  });

  final PokemonNamesStatus status;
  final List<String> allNames;
  final List<String> filteredNames;

  PokemonNamesState copyWith({
    PokemonNamesStatus? status,
    List<String>? allNames,
    List<String>? filteredNames,
  }) {
    return PokemonNamesState(
      status: status ?? this.status,
      allNames: allNames ?? this.allNames,
      filteredNames: filteredNames ?? this.filteredNames,
    );
  }

  @override
  List<Object> get props => [status, allNames, filteredNames];
}
