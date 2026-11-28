import 'package:flutter/material.dart';

import '../models/character.dart';
import '../models/planet.dart';
import '../services/api_service.dart';
import '../theme/theme.dart';
import '../widgets/catalog_item_card.dart';
import '../widgets/catalog_list.dart';
import '../widgets/catalog_search_field.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_state.dart';
import '../widgets/loading_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();

  final TextEditingController _searchController = TextEditingController();

  late Future<List<Character>> _charactersFuture;
  late Future<List<Planet>> _planetsFuture;

  bool _showCharacters = true;

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    _loadInitialData();
  }

  /// Inicia o carregamento de personagens e planetas.
  void _loadInitialData() {
    _charactersFuture = _apiService.getCharacters();
    _planetsFuture = _apiService.getPlanets();
  }

  /// Atualiza os dados da categoria selecionada.
  void _refreshData() {
    setState(() {
      if (_showCharacters) {
        _charactersFuture = _apiService.getCharacters();
      } else {
        _planetsFuture = _apiService.getPlanets();
      }
    });
  }

  /// Altera a categoria exibida no catálogo.
  void _changeCategory(bool showCharacters) {
    setState(() {
      _showCharacters = showCharacters;

      _searchQuery = '';
      _searchController.clear();
    });
  }

  /// Atualiza o texto utilizado na pesquisa.
  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value.trim().toLowerCase();
    });
  }

  /// Filtra os personagens pelo nome.
  List<Character> _filterCharacters(List<Character> characters) {
    if (_searchQuery.isEmpty) {
      return characters;
    }

    return characters.where((character) {
      return character.name.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  /// Filtra os planetas pelo nome.
  List<Planet> _filterPlanets(List<Planet> planets) {
    if (_searchQuery.isEmpty) {
      return planets;
    }

    return planets.where((planet) {
      return planet.name.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dragon Ball ExploraAPI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: _refreshData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Atualizar',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          _buildCategorySelector(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: CatalogSearchField(
              controller: _searchController,
              hintText: _showCharacters
                  ? 'Buscar personagens...'
                  : 'Buscar planetas...',
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: _showCharacters
                ? _buildCharactersContent()
                : _buildPlanetsContent(),
          ),
        ],
      ),
    );
  }

  /// Constrói o seletor entre personagens e planetas.
  Widget _buildCategorySelector() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: SegmentedButton<bool>(
        segments: const [
          ButtonSegment<bool>(
            value: true,
            label: Text('Personagens'),
            icon: Icon(Icons.person_outline),
          ),
          ButtonSegment<bool>(
            value: false,
            label: Text('Planetas'),
            icon: Icon(Icons.public),
          ),
        ],
        selected: {_showCharacters},
        onSelectionChanged: (selection) {
          _changeCategory(selection.first);
        },
        showSelectedIcon: false,
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.black;
            }

            return AppColors.textSecondary;
          }),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.primary;
            }

            return AppColors.card;
          }),
          side: WidgetStateProperty.all(BorderSide.none),
        ),
      ),
    );
  }

  /// Gerencia os estados da consulta de personagens.
  Widget _buildCharactersContent() {
    return FutureBuilder<List<Character>>(
      future: _charactersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingState(message: 'Carregando personagens...');
        }

        if (snapshot.hasError) {
          return ErrorState(onRetry: _refreshData);
        }

        final characters = snapshot.data ?? [];
        final filteredCharacters = _filterCharacters(characters);

        if (filteredCharacters.isEmpty) {
          return EmptyState(
            title: 'Nenhum personagem encontrado',
            message: _searchQuery.isEmpty
                ? 'Não há personagens disponíveis para exibição.'
                : 'Tente pesquisar utilizando outro nome.',
            icon: Icons.person_outline,
          );
        }

        return CatalogList(
          itemCount: filteredCharacters.length,
          itemBuilder: (context, index) {
            final character = filteredCharacters[index];

            return CatalogItemCard(
              title: character.name,
              imageUrl: character.image,
              subtitle: character.race,
              additionalInfo: 'Ki: ${character.ki}',
              imageFit: BoxFit.contain,
              onTap: () {
                _showDetailsMessage();
              },
            );
          },
        );
      },
    );
  }

  /// Gerencia os estados da consulta de planetas.
  Widget _buildPlanetsContent() {
    return FutureBuilder<List<Planet>>(
      future: _planetsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingState(message: 'Carregando planetas...');
        }

        if (snapshot.hasError) {
          return ErrorState(onRetry: _refreshData);
        }

        final planets = snapshot.data ?? [];
        final filteredPlanets = _filterPlanets(planets);

        if (filteredPlanets.isEmpty) {
          return EmptyState(
            title: 'Nenhum planeta encontrado',
            message: _searchQuery.isEmpty
                ? 'Não há planetas disponíveis para exibição.'
                : 'Tente pesquisar utilizando outro nome.',
            icon: Icons.public,
          );
        }

        return CatalogList(
          itemCount: filteredPlanets.length,
          itemBuilder: (context, index) {
            final planet = filteredPlanets[index];

            return CatalogItemCard(
              title: planet.name,
              imageUrl: planet.image,
              subtitle: planet.isDestroyed ? 'Destruído' : 'Preservado',
              onTap: () {
                _showDetailsMessage();
              },
            );
          },
        );
      },
    );
  }

  /// Mensagem temporária até a implementação das telas de detalhes.
  void _showDetailsMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'A navegação para os detalhes será implementada na próxima etapa.',
        ),
      ),
    );
  }
}
