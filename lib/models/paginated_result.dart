
/// Representa o resultado de uma consulta paginada da API.
class PaginatedResult<T> {
  final List<T> items;
  final int currentPage;
  final int totalPages;
  final int totalItems;

  const PaginatedResult({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
  });

  /// Converte a resposta paginada da API em um objeto PaginatedResult.
  factory PaginatedResult.fromJson(
      Map<String, dynamic> json,
      T Function(Map<String, dynamic>) fromJson,
      ) {
    final itemsJson = json['items'] as List<dynamic>? ?? [];
    final meta = json['meta'] as Map<String, dynamic>? ?? {};

    return PaginatedResult<T>(
      items: itemsJson
          .whereType<Map<String, dynamic>>()
          .map(fromJson)
          .toList(),
      currentPage: meta['currentPage'] as int? ?? 1,
      totalPages: meta['totalPages'] as int? ?? 1,
      totalItems: meta['totalItems'] as int? ?? 0,
    );
  }
}
