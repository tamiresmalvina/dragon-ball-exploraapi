
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/character.dart';
import '../models/planet.dart';

/// Responsável pela comunicação com a Dragon Ball API.
class ApiService {
  static const String _baseUrl = 'https://dragonball-api.com/api';

  static const Duration _timeout = Duration(seconds: 15);

  /// Busca a lista de personagens.
  Future<List<Character>> getCharacters({int limit = 10}) async {
    final data = await _getJson('/characters?limit=$limit');

    final items = data['items'] as List<dynamic>? ?? [];

    return items
        .whereType<Map<String, dynamic>>()
        .map(Character.fromJson)
        .toList();
  }

  /// Busca a lista de planetas.
  Future<List<Planet>> getPlanets({int limit = 10}) async {
    final data = await _getJson('/planets?limit=$limit');

    final items = data['items'] as List<dynamic>? ?? [];

    return items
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

  /// Executa uma requisição GET e converte a resposta para JSON.
  Future<Map<String, dynamic>> _getJson(String endpoint) async {
    final uri = Uri.parse('$_baseUrl$endpoint');

    final response = await http.get(uri).timeout(_timeout);

    if (response.statusCode != 200) {
      throw ApiException(
        'Não foi possível carregar os dados. '
            'Código HTTP: ${response.statusCode}.',
      );
    }

    final decodedData = jsonDecode(response.body);

    if (decodedData is! Map<String, dynamic>) {
      throw const FormatException(
        'A resposta da API possui um formato inválido.',
      );
    }

    return decodedData;
  }
}

/// Representa um erro ocorrido durante a comunicação com a API.
class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => message;
}
