import 'dart:developer' as developer;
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
              headers: {'X-Api-Key': '5550f8f1-e89c-455a-9424-42d5b539d5f6'},
            ),
          );

  final Dio _dio;
  final String _baseUrl = 'https://api.pokemontcg.io/v2';

  @override
  Future<List<PokemonCard>> getCards({
    required int page,
    int pageSize = 20,
    String? name,
    String? type,
  }) async {
    try {
      final url = '$_baseUrl/cards';
      final queryParams = {
        'page': page,
        'pageSize': pageSize,
        'orderBy': 'name',
        if (name != null) 'q': 'name:"$name*"',
        if (type != null) 'q': 'types:$type',
      };

      developer.log(
        'Making API call to: $url with params: $queryParams',
        name: 'PokemonCardRepository',
      );

      final response = await _dio.get(
        url,
        queryParameters: queryParams,
      );

      developer.log(
        'API response status: ${response.statusCode}',
        name: 'PokemonCardRepository',
      );
      developer.log(
        'API response data (first 200 chars): ${response.data.toString().substring(0, (response.data.toString().length > 200 ? 200 : response.data.toString().length))}',
        name: 'PokemonCardRepository',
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
        developer.log(
          'API call failed with status: ${response.statusCode} and data: ${response.data}',
          name: 'PokemonCardRepository',
          error: 'Failed to load Pokémon cards',
        );
        throw Exception('Failed to load Pokémon cards');
      }
    } on DioException catch (e) {
      developer.log(
        'DioException caught: ${e.message}',
        name: 'PokemonCardRepository',
        error: e,
        stackTrace: e.stackTrace,
      );
      throw Exception('Failed to load Pokémon cards: ${e.message}');
    } catch (e, s) {
      developer.log(
        'Unexpected error caught: $e',
        name: 'PokemonCardRepository',
        error: e,
        stackTrace: s,
      );
      throw Exception('Failed to load Pokémon cards: $e');
    }
  }

  @override
  Future<List<String>> getAllPokemonNames() async {
    final uniqueNames = <String>{};
    var page = 1;
    var hasMore = true;

    try {
      while (hasMore) {
        final url = '$_baseUrl/cards';
        final queryParams = {
          'page': page,
          'pageSize': 250, // Max page size for names
          'select': 'name',
        };

        developer.log(
          'Making API call for names to: $url with params: $queryParams',
          name: 'PokemonCardRepository',
        );

        final response = await _dio.get(
          url,
          queryParameters: queryParams,
        );

        developer.log(
          'API names response status: ${response.statusCode}',
          name: 'PokemonCardRepository',
        );

        if (response.statusCode == 200 && response.data != null) {
          final results = response.data['data'] as List;
          if (results.isEmpty) {
            hasMore = false;
          } else {
            for (final cardData in results) {
              if (cardData is Map<String, dynamic> && cardData.containsKey('name')) {
                uniqueNames.add(cardData['name'] as String);
              }
            }
            page++;
          }
        } else {
          developer.log(
            'API call for names failed with status: ${response.statusCode} and data: ${response.data}',
            name: 'PokemonCardRepository',
            error: 'Failed to load Pokémon names',
          );
          throw Exception('Failed to load Pokémon names');
        }
      }
    } on DioException catch (e) {
      developer.log(
        'DioException caught while fetching names: ${e.message}',
        name: 'PokemonCardRepository',
        error: e,
        stackTrace: e.stackTrace,
      );
      throw Exception('Failed to load Pokémon names: ${e.message}');
    } catch (e, s) {
      developer.log(
        'Unexpected error caught while fetching names: $e',
        name: 'PokemonCardRepository',
        error: e,
        stackTrace: s,
      );
      throw Exception('Failed to load Pokémon names: $e');
    }

    return uniqueNames.toList()..sort();
  }
}
