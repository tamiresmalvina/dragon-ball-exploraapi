import 'character.dart';
import '../translations/planet_translation.dart';

/// Representa um planeta recebido da Dragon Ball API.
class Planet {
  final int id;
  final String name;
  final String? image;
  final bool isDestroyed;
  final String? description;
  final List<Character> characters;

  const Planet({
    required this.id,
    required this.name,
    required this.image,
    required this.isDestroyed,
    required this.description,
    required this.characters,
  });

  /// Converte os dados JSON da API em um objeto Planet.
  factory Planet.fromJson(
    Map<String, dynamic> json, {
    bool includeCharacters = true,
  }) {
    final planet = Planet(
      id: json['id'] as int,
      name: PlanetTranslation.translateName(
        json['name'] as String? ?? 'Nome desconhecido',
      ),
      description: PlanetTranslation.translateDescription(
        json['id'] as int,
        json['description'] as String?,
      ),
      image: json['image'] as String?,
      isDestroyed: json['isDestroyed'] as bool? ?? false,
      characters: const [],
    );

    if (!includeCharacters) {
      return planet;
    }

    final charactersJson = json['characters'] as List<dynamic>? ?? [];

    return Planet(
      id: planet.id,
      name: planet.name,
      image: planet.image,
      isDestroyed: planet.isDestroyed,
      description: planet.description,
      characters: charactersJson
          .whereType<Map<String, dynamic>>()
          .map(
            (characterJson) =>
                Character.fromJson(characterJson, originPlanet: planet),
          )
          .toList(),
    );
  }
}
