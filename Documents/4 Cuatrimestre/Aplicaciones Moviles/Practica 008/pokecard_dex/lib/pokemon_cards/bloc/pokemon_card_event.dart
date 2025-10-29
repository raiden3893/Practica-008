part of 'pokemon_card_bloc.dart';

abstract class PokemonCardEvent extends Equatable {
  const PokemonCardEvent();
}

class CardsFetched extends PokemonCardEvent {
  const CardsFetched({this.name, this.type});

  final String? name;
  final String? type;

  @override
  List<Object?> get props => [name, type];
}

class CardsRefreshed extends PokemonCardEvent {
  const CardsRefreshed({this.name, this.type});

  final String? name;
  final String? type;

  @override
  List<Object?> get props => [name, type];
}
