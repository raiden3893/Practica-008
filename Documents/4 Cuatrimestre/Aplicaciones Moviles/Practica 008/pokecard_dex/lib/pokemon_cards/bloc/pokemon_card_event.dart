part of 'pokemon_card_bloc.dart';

abstract class PokemonCardEvent extends Equatable {
  const PokemonCardEvent();
}

class CardsFetched extends PokemonCardEvent {
  const CardsFetched({this.name});

  final String? name;

  @override
  List<Object?> get props => [name];
}
