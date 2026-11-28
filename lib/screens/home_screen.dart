
import 'dart:async';

import 'package:flutter/material.dart';

import '../models/paginated_result.dart';
import '../models/character.dart';
import '../models/planet.dart';
import '../services/api_service.dart';
import '../theme/theme.dart';
import '../widgets/catalog_item_card.dart';
import '../widgets/catalog_list.dart';
import '../widgets/catalog_pagination.dart';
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

  final TextEditingController _searchController =
  TextEditingController();

  // Consultas paginadas.
  late Future<PaginatedResult<Character>> _charactersFuture;
  late Future<PaginatedResult<Planet>> _planetsFuture;

  // Consultas de pesquisa.
  Future<List<Character>>? _characterSearchFuture;
  Future<List<Planet>>? _planetSearchFuture;

  // Controle das páginas de cada categoria.
  int _characterPage = 1;
  int _planetPage = 1;

  static const int _itemsPerPage = 10;

  bool _showCharacters = true;

  String _searchQuery = '';

  // Controle do intervalo de espera da pesquisa.
  Timer? _searchDebounce;
  bool _isSearchDebouncing = false;

  @override
  void initState() {
    super.initState();

    _loadInitialData();
  }

  /// Inicia o carregamento da primeira página de cada categoria.
  void _loadInitialData() {
    _charactersFuture = _apiService.getCharacters(
      page: _characterPage,
      limit: _itemsPerPage,
    );

    _planetsFuture = _apiService.getPlanets(
      page: _planetPage,
      limit: _itemsPerPage,
    );
  }

  /// Atualiza os dados da categoria selecionada.
  void _refreshData() {
    _searchDebounce?.cancel();

    setState(() {
      _isSearchDebouncing = false;

      if (_searchQuery.isNotEmpty) {
        if (_showCharacters) {
          _characterSearchFuture =
              _apiService.searchCharacters(_searchQuery);
        } else {
          _planetSearchFuture =
              _apiService.searchPlanets(_searchQuery);
        }
      } else {
        if (_showCharacters) {
          _charactersFuture = _apiService.getCharacters(
            page: _characterPage,
            limit: _itemsPerPage,
          );
        } else {
          _planetsFuture = _apiService.getPlanets(
            page: _planetPage,
            limit: _itemsPerPage,
          );
        }
      }
    });
  }

  /// Altera a categoria exibida no catálogo.
  void _changeCategory(bool showCharacters) {
    _searchDebounce?.cancel();

    setState(() {
      _showCharacters = showCharacters;

      _searchQuery = '';
      _searchController.clear();

      _characterSearchFuture = null;
      _planetSearchFuture = null;

      _isSearchDebouncing = false;
    });
  }

  /// Atualiza a pesquisa e aguarda um pequeno intervalo antes da requisição.
  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();

    final query = value.trim();

    setState(() {
      _searchQuery = query;

      if (query.isEmpty) {
        _characterSearchFuture = null;
        _planetSearchFuture = null;
        _isSearchDebouncing = false;
      } else {
        _isSearchDebouncing = true;
      }
    });

    if (query.isEmpty) {
      return;
    }

    _searchDebounce = Timer(
      const Duration(milliseconds: 400),
          () {
        if (!mounted) return;

        setState(() {
          _isSearchDebouncing = false;

          if (_showCharacters) {
            _characterSearchFuture =
                _apiService.searchCharacters(query);
          } else {
            _planetSearchFuture =
                _apiService.searchPlanets(query);
          }
        });
      },
    );
  }

  /// Carrega outra página de personagens.
  void _changeCharacterPage(int page) {
    setState(() {
      _characterPage = page;

      _charactersFuture = _apiService.getCharacters(
        page: page,
        limit: _itemsPerPage,
      );
    });
  }

  /// Carrega outra página de planetas.
  void _changePlanetPage(int page) {
    setState(() {
      _planetPage = page;

      _planetsFuture = _apiService.getPlanets(
        page: page,
        limit: _itemsPerPage,
      );
    });
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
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
    if (_isSearchDebouncing) {
      return const LoadingState(
        message: 'Pesquisando personagens...',
      );
    }

    if (_searchQuery.isNotEmpty) {
      return FutureBuilder<List<Character>>(
        future: _characterSearchFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingState(
              message: 'Pesquisando personagens...',
            );
          }

          if (snapshot.hasError) {
            return ErrorState(onRetry: _refreshData);
          }

          final characters = snapshot.data ?? [];

          if (characters.isEmpty) {
            return const EmptyState(
              title: 'Nenhum personagem encontrado',
              message: 'Tente pesquisar utilizando outro nome.',
              icon: Icons.person_outline,
            );
          }

          return _buildCharacterList(characters);
        },
      );
    }

    return FutureBuilder<PaginatedResult<Character>>(
      future: _charactersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingState(
            message: 'Carregando personagens...',
          );
        }

        if (snapshot.hasError) {
          return ErrorState(onRetry: _refreshData);
        }

        final result = snapshot.data;

        if (result == null || result.items.isEmpty) {
          return const EmptyState(
            title: 'Nenhum personagem encontrado',
            message: 'Não há personagens disponíveis para exibição.',
            icon: Icons.person_outline,
          );
        }

        return Column(
          children: [
            Expanded(
              child: _buildCharacterList(result.items),
            ),
            CatalogPagination(
              currentPage: result.currentPage,
              totalPages: result.totalPages,
              onPageChanged: _changeCharacterPage,
            ),
          ],
        );
      },
    );
  }

  /// Constrói a lista de personagens.
  Widget _buildCharacterList(List<Character> characters) {
    return CatalogList(
      itemCount: characters.length,
      itemBuilder: (context, index) {
        final character = characters[index];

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
  }

  /// Gerencia os estados da consulta de planetas.
  Widget _buildPlanetsContent() {
    if (_isSearchDebouncing) {
      return const LoadingState(
        message: 'Pesquisando planetas...',
      );
    }

    if (_searchQuery.isNotEmpty) {
      return FutureBuilder<List<Planet>>(
        future: _planetSearchFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingState(
              message: 'Pesquisando planetas...',
            );
          }

          if (snapshot.hasError) {
            return ErrorState(onRetry: _refreshData);
          }

          final planets = snapshot.data ?? [];

          if (planets.isEmpty) {
            return const EmptyState(
              title: 'Nenhum planeta encontrado',
              message: 'Tente pesquisar utilizando outro nome.',
              icon: Icons.public,
            );
          }

          return _buildPlanetList(planets);
        },
      );
    }

    return FutureBuilder<PaginatedResult<Planet>>(
      future: _planetsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingState(
            message: 'Carregando planetas...',
          );
        }

        if (snapshot.hasError) {
          return ErrorState(onRetry: _refreshData);
        }

        final result = snapshot.data;

        if (result == null || result.items.isEmpty) {
          return const EmptyState(
            title: 'Nenhum planeta encontrado',
            message: 'Não há planetas disponíveis para exibição.',
            icon: Icons.public,
          );
        }

        return Column(
          children: [
            Expanded(
              child: _buildPlanetList(result.items),
            ),
            CatalogPagination(
              currentPage: result.currentPage,
              totalPages: result.totalPages,
              onPageChanged: _changePlanetPage,
            ),
          ],
        );
      },
    );
  }

  /// Constrói a lista de planetas.
  Widget _buildPlanetList(List<Planet> planets) {
    return CatalogList(
      itemCount: planets.length,
      itemBuilder: (context, index) {
        final planet = planets[index];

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
