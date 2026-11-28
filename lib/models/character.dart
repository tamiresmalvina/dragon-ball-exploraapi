import 'planet.dart';
import '../translations/character_translation.dart';

/// Representa um personagem recebido da Dragon Ball API.
class Character {
  final int id;
  final String name;
  final String? image;
  final String race;
  final String gender;
  final String ki;
  final String maxKi;
  final String? description;
  final String affiliation;
  final Planet? originPlanet;

  const Character({
    required this.id,
    required this.name,
    required this.image,
    required this.race,
    required this.gender,
    required this.ki,
    required this.maxKi,
    required this.description,
    required this.affiliation,
    required this.originPlanet,
  });

  /// Converte os dados JSON da API em um objeto Character.
  factory Character.fromJson(
    Map<String, dynamic> json, {
    Planet? originPlanet,
  }) {
    final originPlanetJson = json['originPlanet'];

    return Character(
      id: json['id'] as int,
      name: CharacterTranslation.translateName(
        json['name'] as String? ?? 'Nome desconhecido',
      ),
      race: CharacterTranslation.translateRace(
        json['race'] as String? ?? 'Não informada',
      ),
      gender: CharacterTranslation.translateGender(
        json['gender'] as String? ?? 'Não informado',
      ),
      description: CharacterTranslation.translateDescription(
        json['id'] as int,
        json['description'] as String?,
      ),
      affiliation: CharacterTranslation.translateAffiliation(
        json['affiliation'] as String? ?? 'Não informada',
      ),
      image: json['image'] as String?,
      ki: CharacterTranslation.translateKi(
        json['ki'] as String? ?? 'Não informado',
      ),
      maxKi: CharacterTranslation.translateKi(
        json['maxKi'] as String? ?? 'Não informado',
      ),
      originPlanet:
          originPlanet ??
          (originPlanetJson is Map<String, dynamic>
              ? Planet.fromJson(originPlanetJson, includeCharacters: false)
              : null),
    );
  }
}
