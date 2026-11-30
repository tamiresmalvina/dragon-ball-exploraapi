import 'package:flutter/material.dart';

import '../models/character.dart';
import '../models/planet.dart';
import '../services/api_service.dart';
import '../theme/theme.dart';
import 'character_detail_screen.dart';

class PlanetDetailScreen extends StatefulWidget {
  final Planet planet;

  const PlanetDetailScreen({super.key, required this.planet});

  @override
  State<PlanetDetailScreen> createState() => _PlanetDetailScreenState();
}

class _PlanetDetailScreenState extends State<PlanetDetailScreen> {
  final ApiService _apiService = ApiService();

  late Future<List<Character>> _inhabitantsFuture;

  @override
  void initState() {
    super.initState();

    _loadInhabitants();
  }

  /// Busca os habitantes somente quando eles não vieram na listagem.
  void _loadInhabitants() {
    _inhabitantsFuture = _getInhabitants();
  }

  /// Recupera os habitantes do planeta.
  Future<List<Character>> _getInhabitants() async {
    // Aproveita os habitantes caso já estejam disponíveis no objeto recebido.
    if (widget.planet.characters.isNotEmpty) {
      return widget.planet.characters;
    }

    // Consulta os dados complementares para recuperar os habitantes.
    final detailedPlanet = await _apiService.getPlanetById(widget.planet.id);

    return detailedPlanet.characters;
  }

  /// Tenta carregar novamente os habitantes.
  void _retryInhabitants() {
    setState(() {
      _loadInhabitants();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detalhes do planeta',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: _buildPlanetContent(context, widget.planet),
    );
  }

  /// Constrói o conteúdo principal da tela.
  Widget _buildPlanetContent(BuildContext context, Planet planet) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPlanetImage(planet),
          const SizedBox(height: 24),

          _buildPlanetHeader(planet),
          const SizedBox(height: 24),

          _buildSectionTitle('Informações'),
          const SizedBox(height: 12),

          _buildInfoCard(
            icon: Icons.tag,
            label: 'ID',
            value: planet.id.toString(),
          ),
          _buildInfoCard(
            icon: Icons.public,
            label: 'Estado',
            value: planet.isDestroyed ? 'Destruído' : 'Preservado',
          ),

          const SizedBox(height: 24),

          _buildSectionTitle('Descrição'),
          const SizedBox(height: 12),

          _buildDescription(planet),
          const SizedBox(height: 24),

          _buildInhabitants(context),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// Exibe a imagem do planeta.
  Widget _buildPlanetImage(Planet planet) {
    final imageUrl = planet.image;

    return Container(
      width: double.infinity,
      height: 250,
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

                return const Center(child: CircularProgressIndicator());
              },
            )
          : _buildImagePlaceholder(),
    );
  }

  /// Exibe um ícone quando a imagem não está disponível.
  Widget _buildImagePlaceholder() {
    return const Center(
      child: Icon(Icons.public, size: 80, color: AppColors.textSecondary),
    );
  }

  /// Exibe o nome do planeta.
  Widget _buildPlanetHeader(Planet planet) {
    return Text(
      planet.name,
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

  /// Exibe uma informação individual do planeta.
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
          Icon(icon, color: AppColors.secondary, size: 24),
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

  /// Exibe a descrição do planeta.
  Widget _buildDescription(Planet planet) {
    final description = planet.description;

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

  /// Exibe a lista expansível de habitantes do planeta.
  Widget _buildInhabitants(BuildContext context) {
    return FutureBuilder<List<Character>>(
      future: _inhabitantsFuture,
      builder: (context, snapshot) {
        final characters = snapshot.data ?? [];

        return Material(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          clipBehavior: Clip.antiAlias,
          child: ExpansionTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide.none,
            ),
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide.none,
            ),
            initiallyExpanded: true,
            iconColor: AppColors.secondary,
            collapsedIconColor: AppColors.textSecondary,
            title: Text(
              snapshot.hasData
                  ? 'Habitantes (${characters.length})'
                  : 'Habitantes',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            children: [
              if (snapshot.connectionState == ConnectionState.waiting)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      SizedBox(width: 14),
                      Text(
                        'Carregando habitantes...',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                )
              else if (snapshot.hasError)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Não foi possível carregar os habitantes.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: _retryInhabitants,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Tentar novamente'),
                      ),
                    ],
                  ),
                )
              else if (characters.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Nenhum habitante disponível para este planeta.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                )
              else
                ...characters.map((character) {
                  return ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.surface,
                      child: Icon(
                        Icons.person_outline,
                        color: AppColors.secondary,
                      ),
                    ),
                    title: Text(
                      character.name,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: AppColors.textSecondary,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return CharacterDetailScreen(character: character);
                          },
                        ),
                      );
                    },
                  );
                }),
            ],
          ),
        );
      },
    );
  }
}
