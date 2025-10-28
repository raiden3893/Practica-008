import 'package:dio/dio.dart';
import 'package:pokecard_dex/pokemon_cards/data/models/pokemon_card_model.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

class PokemonCardRepositoryImpl implements PokemonCardRepository {
  PokemonCardRepositoryImpl({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              headers: {'X-Api-Key': '4b042390-11f3-4aee-ae49-603dc23a272f'},
            ),
          );

  final Dio _dio;
  final String _baseUrl = 'https://api.pokemontcg.io/v2';

  @override
  Future<List<PokemonCard>> getCards({
    required int page,
    int pageSize = 5,
    String? name,
    String? type,
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/cards',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          'orderBy': 'name',
          if (name != null) 'q': 'name:"$name*"',
          if (type != null) 'q': 'types:$type',
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['data'] as List;
        final cards = results
            .map(
              (cardData) => PokemonCardModel.fromJson(
                cardData as Map<String, dynamic>,
              ).toEntity(),
            )
            .toList();
        return cards;
      } else {
        throw Exception('Failed to load Pokémon cards');
      }
    } on DioException catch (e) {
      throw Exception('Failed to load Pokémon cards: ${e.message}');
    }
  }
}
