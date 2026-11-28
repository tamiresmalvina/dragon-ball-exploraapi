
import 'package:flutter/material.dart';

/// Lista reutilizável para apresentar os itens do catálogo.
class CatalogList extends StatelessWidget {
  final int itemCount;
  final Widget Function(BuildContext context, int index) itemBuilder;

  const CatalogList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      itemCount: itemCount,
      itemBuilder: itemBuilder,
    );
  }
}
