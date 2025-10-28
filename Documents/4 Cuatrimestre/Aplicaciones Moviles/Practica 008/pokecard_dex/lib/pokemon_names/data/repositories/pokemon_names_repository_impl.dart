import 'package:pokecard_dex/pokemon_names/domain/repositories/pokemon_names_repository.dart';

class PokemonNamesRepositoryImpl implements PokemonNamesRepository {
  @override
  Future<List<String>> getPokemonNames() async {
    return [
      'bulbasaur',
      'ivysaur',
      'venusaur',
      'charmander',
      'charmeleon',
      'charizard',
      'squirtle',
      'wartortle',
      'blastoise',
      'caterpie',
      'metapod',
      'butterfree',
      'weedle',
      'kakuna',
      'beedrill',
      'pidgey',
      'pidgeotto',
      'pidgeot',
      'rattata',
      'raticate',
    ];
  }
}
