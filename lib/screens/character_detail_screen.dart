import 'package:flutter/material.dart';

import '../models/character.dart';
import '../services/api_service.dart';
import '../theme/theme.dart';
import 'planet_detail_screen.dart';

class CharacterDetailScreen extends StatefulWidget {
  final Character character;

  const CharacterDetailScreen({super.key, required this.character});

  @override
  State<CharacterDetailScreen> createState() => _CharacterDetailScreenState();
}

class _CharacterDetailScreenState extends State<CharacterDetailScreen> {
  final ApiService _apiService = ApiService();

  late Future<Character> _characterFuture;

  @override
  void initState() {
    super.initState();

    _loadCharacter();
  }

  /// Busca os dados completos do personagem.
  void _loadCharacter() {
    _characterFuture = _apiService.getCharacterById(widget.character.id);
  }

  /// Tenta carregar novamente os dados do personagem.
  void _retryLoading() {
    setState(() {
      _loadCharacter();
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
      body: FutureBuilder<Character>(
        future: _characterFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || snapshot.data == null) {
            return _buildErrorState();
          }

          return _buildCharacterContent(snapshot.data!);
        },
      ),
    );
  }

  /// Exibe uma mensagem de erro e permite tentar novamente.
  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 56,
              color: AppColors.secondary,
            ),
            const SizedBox(height: 16),
            const Text(
              'Não foi possível carregar os dados do personagem.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _retryLoading,
              icon: const Icon(Icons.refresh),
              label: const Text('Tentar novamente'),
            ),
          ],
        ),
      ),
    );
  }

  /// Constrói o conteúdo principal da tela.
  Widget _buildCharacterContent(Character character) {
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
            icon: Icons.person_outline,
            label: 'Raça',
            value: character.race,
          ),
          _buildInfoCard(
            icon: Icons.wc,
            label: 'Gênero',
            value: character.gender,
          ),
          _buildInfoCard(icon: Icons.bolt, label: 'Ki', value: character.ki),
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

          _buildOriginPlanet(context, character),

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

                return const Center(child: CircularProgressIndicator());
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
  Widget _buildOriginPlanet(BuildContext context, Character character) {
    final planet = character.originPlanet;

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
              const Icon(Icons.public, color: AppColors.secondary, size: 26),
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
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
