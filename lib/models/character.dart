
import 'planet.dart';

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
      name: json['name'] as String? ?? 'Nome desconhecido',
      image: json['image'] as String?,
      race: json['race'] as String? ?? 'Não informada',
      gender: json['gender'] as String? ?? 'Não informado',
      ki: json['ki'] as String? ?? 'Não informado',
      maxKi: json['maxKi'] as String? ?? 'Não informado',
      description: json['description'] as String?,
      affiliation: json['affiliation'] as String? ?? 'Não informada',
      originPlanet: originPlanet ??
          (originPlanetJson is Map<String, dynamic>
              ? Planet.fromJson(
            originPlanetJson,
            includeCharacters: false,
          )
              : null),
    );
  }
}
