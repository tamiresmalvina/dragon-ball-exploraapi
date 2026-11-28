
import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Card reutilizável para exibir personagens e planetas.
class CatalogItemCard extends StatelessWidget {
  final String title;
  final String? imageUrl;
  final String subtitle;
  final String? additionalInfo;
  final VoidCallback onTap;
  final BoxFit imageFit;

  const CatalogItemCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.subtitle,
    this.additionalInfo,
    this.imageFit = BoxFit.cover,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              _buildImage(),
              const SizedBox(width: 14),
              Expanded(
                child: _buildInformation(),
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
  }

  /// Constrói a imagem do item com tratamento de falhas.
  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 90,
        height: 100,
        child: imageUrl == null || imageUrl!.isEmpty
            ? _buildImagePlaceholder()
            : Image.network(
          imageUrl!,
          fit: imageFit,
          errorBuilder: (context, error, stackTrace) {
            return _buildImagePlaceholder();
          },
        ),
      ),
    );
  }

  /// Imagem substituta quando não há imagem disponível.
  Widget _buildImagePlaceholder() {
    return Container(
      color: AppColors.surface,
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_not_supported_outlined,
        size: 32,
        color: AppColors.textMuted,
      ),
    );
  }

  /// Informações textuais do item.
  Widget _buildInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.textSecondary,
          ),
        ),
        if (additionalInfo != null &&
            additionalInfo!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            additionalInfo!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }
}
