
import 'package:flutter/material.dart';

import '../models/character.dart';
import '../models/planet.dart';
import '../services/api_service.dart';
import '../theme/theme.dart';
import 'planet_detail_screen.dart';

class CharacterDetailScreen extends StatefulWidget {
  final Character character;

  const CharacterDetailScreen({
    super.key,
    required this.character,
  });

  @override
  State<CharacterDetailScreen> createState() =>
      _CharacterDetailScreenState();
}

class _CharacterDetailScreenState extends State<CharacterDetailScreen> {
  final ApiService _apiService = ApiService();

  late Future<Planet?> _originPlanetFuture;

  @override
  void initState() {
    super.initState();

    _loadOriginPlanet();
  }

  /// Busca o planeta de origem somente quando ele não veio na listagem.
  void _loadOriginPlanet() {
    _originPlanetFuture = _getOriginPlanet();
  }

  /// Recupera o planeta de origem do personagem.
  Future<Planet?> _getOriginPlanet() async {
    // Aproveita o planeta caso ele já esteja disponível no objeto recebido.
    if (widget.character.originPlanet != null) {
      return widget.character.originPlanet;
    }

    // Consulta os dados complementares para recuperar o planeta de origem.
    final detailedCharacter = await _apiService.getCharacterById(
      widget.character.id,
    );

    return detailedCharacter.originPlanet;
  }

  /// Tenta carregar novamente o planeta de origem.
  void _retryOriginPlanet() {
    setState(() {
      _loadOriginPlanet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detalhes do personagem',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: _buildCharacterContent(context, widget.character),
    );
  }

  /// Constrói o conteúdo principal da tela.
  Widget _buildCharacterContent(BuildContext context, Character character) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCharacterImage(character),
          const SizedBox(height: 24),

          _buildCharacterHeader(character),
          const SizedBox(height: 24),

          _buildSectionTitle('Informações'),
          const SizedBox(height: 12),

          _buildInfoCard(
            icon: Icons.tag,
            label: 'ID',
            value: character.id.toString(),
          ),
          _buildInfoCard(
            icon: Icons.person_outline,
            label: 'Raça',
            value: character.race,
          ),
          _buildInfoCard(
            icon: Icons.wc,
            label: 'Gênero',
            value: character.gender,
          ),
          _buildInfoCard(
            icon: Icons.bolt,
            label: 'Ki',
            value: character.ki,
          ),
          _buildInfoCard(
            icon: Icons.flash_on,
            label: 'Ki máximo',
            value: character.maxKi,
          ),
          _buildInfoCard(
            icon: Icons.groups_outlined,
            label: 'Afiliação',
            value: character.affiliation,
          ),

          const SizedBox(height: 24),

          _buildSectionTitle('Descrição'),
          const SizedBox(height: 12),

          _buildDescription(character),

          const SizedBox(height: 24),

          _buildSectionTitle('Planeta de origem'),
          const SizedBox(height: 12),

          _buildOriginPlanet(context),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// Exibe a imagem do personagem.
  Widget _buildCharacterImage(Character character) {
    final imageUrl = character.image;

    return Container(
      width: double.infinity,
      height: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: imageUrl != null && imageUrl.isNotEmpty
          ? Image.network(
        imageUrl,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _buildImagePlaceholder();
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      )
          : _buildImagePlaceholder(),
    );
  }

  /// Exibe um ícone quando a imagem não está disponível.
  Widget _buildImagePlaceholder() {
    return const Center(
      child: Icon(
        Icons.person_outline,
        size: 80,
        color: AppColors.textSecondary,
      ),
    );
  }

  /// Exibe o nome do personagem.
  Widget _buildCharacterHeader(Character character) {
    return Text(
      character.name,
      style: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  /// Constrói o título de uma seção.
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  /// Exibe uma informação individual do personagem.
  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.secondary,
            size: 24,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value.isEmpty ? 'Não informado' : value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Exibe a descrição do personagem.
  Widget _buildDescription(Character character) {
    final description = character.description;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        description != null && description.isNotEmpty
            ? description
            : 'Descrição não disponível.',
        style: const TextStyle(
          fontSize: 14,
          height: 1.5,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  /// Exibe o planeta de origem e permite acessar seus detalhes.
  Widget _buildOriginPlanet(BuildContext context) {
    return FutureBuilder<Planet?>(
      future: _originPlanetFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                SizedBox(width: 14),
                Text(
                  'Carregando planeta de origem...',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          );
        }

        if (snapshot.hasError) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Não foi possível carregar o planeta de origem.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: _retryOriginPlanet,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Tentar novamente'),
                ),
              ],
            ),
          );
        }

        final planet = snapshot.data;

        if (planet == null) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Planeta de origem não informado.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          );
        }

        return Material(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return PlanetDetailScreen(planet: planet);
                  },
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(
                    Icons.public,
                    color: AppColors.secondary,
                    size: 26,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Planeta',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          planet.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
