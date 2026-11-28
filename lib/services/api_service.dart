import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/character.dart';
import '../models/planet.dart';
import '../models/paginated_result.dart';

/// Responsável pela comunicação com a Dragon Ball API.
class ApiService {
  static const String _baseUrl = 'https://dragonball-api.com/api';

  static const Duration _timeout = Duration(seconds: 15);

  // Cache dos catálogos completos para pesquisas locais.
  Future<List<Character>>? _allCharactersFuture;
  Future<List<Planet>>? _allPlanetsFuture;

  /// Busca uma página de personagens.
  Future<PaginatedResult<Character>> getCharacters({
    int page = 1,
    int limit = 10,
  }) async {
    final data = await _getJson('/characters?page=$page&limit=$limit');

    return PaginatedResult.fromJson(data, Character.fromJson);
  }

  /// Busca uma página de planetas.
  Future<PaginatedResult<Planet>> getPlanets({
    int page = 1,
    int limit = 10,
  }) async {
    final data = await _getJson('/planets?page=$page&limit=$limit');

    return PaginatedResult.fromJson(data, Planet.fromJson);
  }

  /// Pesquisa personagens considerando os nomes traduzidos.
  Future<List<Character>> searchCharacters(String name) async {
    try {
      final characters = await (_allCharactersFuture ??= _loadAllCharacters());

      final query = name.trim().toLowerCase();

      return characters
          .where((character) => character.name.toLowerCase().contains(query))
          .toList();
    } catch (_) {
      _allCharactersFuture = null;
      rethrow;
    }
  }

  /// Pesquisa planetas considerando os nomes traduzidos.
  Future<List<Planet>> searchPlanets(String name) async {
    try {
      final planets = await (_allPlanetsFuture ??= _loadAllPlanets());

      final query = name.trim().toLowerCase();

      return planets
          .where((planet) => planet.name.toLowerCase().contains(query))
          .toList();
    } catch (_) {
      _allPlanetsFuture = null;
      rethrow;
    }
  }

  /// Busca os detalhes de um personagem pelo ID.
  Future<Character> getCharacterById(int id) async {
    final data = await _getJson('/characters/$id');

    return Character.fromJson(data);
  }

  /// Busca os detalhes de um planeta pelo ID.
  Future<Planet> getPlanetById(int id) async {
    final data = await _getJson('/planets/$id');

    return Planet.fromJson(data);
  }

  /// Carrega todas as páginas de personagens.
  Future<List<Character>> _loadAllCharacters() async {
    final firstPage = await getCharacters(page: 1, limit: 10);

    final characters = [...firstPage.items];

    for (int page = 2; page <= firstPage.totalPages; page++) {
      final result = await getCharacters(page: page, limit: 10);
      characters.addAll(result.items);
    }

    return characters;
  }

  /// Carrega todas as páginas de planetas.
  Future<List<Planet>> _loadAllPlanets() async {
    final firstPage = await getPlanets(page: 1, limit: 10);

    final planets = [...firstPage.items];

    for (int page = 2; page <= firstPage.totalPages; page++) {
      final result = await getPlanets(page: page, limit: 10);
      planets.addAll(result.items);
    }

    return planets;
  }

  /// Executa uma requisição GET e retorna os dados convertidos em JSON.
  Future<dynamic> _getDecodedJson(Uri uri) async {
    final response = await http.get(uri).timeout(_timeout);

    if (response.statusCode != 200) {
      throw ApiException(
        'Não foi possível carregar os dados. '
        'Código HTTP: ${response.statusCode}.',
      );
    }

    return jsonDecode(response.body);
  }

  /// Executa uma requisição GET que deve retornar um objeto JSON.
  Future<Map<String, dynamic>> _getJson(String endpoint) async {
    final uri = Uri.parse('$_baseUrl$endpoint');
    final data = await _getDecodedJson(uri);

    if (data is! Map<String, dynamic>) {
      throw const FormatException(
        'A resposta da API possui um formato inválido.',
      );
    }

    return data;
  }
}

/// Representa um erro ocorrido durante a comunicação com a API.
class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => message;
}
