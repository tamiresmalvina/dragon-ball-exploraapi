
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

  /// Busca uma página de personagens.
  Future<PaginatedResult<Character>> getCharacters({
    int page = 1,
    int limit = 10,
  }) async {
    final data = await _getJson(
      '/characters?page=$page&limit=$limit',
    );

    return PaginatedResult.fromJson(
      data,
      Character.fromJson,
    );
  }

  /// Busca uma página de planetas.
  Future<PaginatedResult<Planet>> getPlanets({
    int page = 1,
    int limit = 10,
  }) async {
    final data = await _getJson(
      '/planets?page=$page&limit=$limit',
    );

    return PaginatedResult.fromJson(
      data,
      Planet.fromJson,
    );
  }

  /// Pesquisa personagens pelo nome.
  Future<List<Character>> searchCharacters(String name) async {
    final uri = Uri.parse('$_baseUrl/characters').replace(
      queryParameters: {'name': name},
    );

    final data = await _getDecodedJson(uri);

    if (data is! List<dynamic>) {
      throw const FormatException(
        'A resposta da pesquisa de personagens possui um formato inválido.',
      );
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(Character.fromJson)
        .toList();
  }

  /// Pesquisa planetas pelo nome.
  Future<List<Planet>> searchPlanets(String name) async {
    final uri = Uri.parse('$_baseUrl/planets').replace(
      queryParameters: {'name': name},
    );

    final data = await _getDecodedJson(uri);

    if (data is! List<dynamic>) {
      throw const FormatException(
        'A resposta da pesquisa de planetas possui um formato inválido.',
      );
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map(Planet.fromJson)
        .toList();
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
