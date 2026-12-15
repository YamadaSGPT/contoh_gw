import 'package:flutter/material.dart';

import 'category_icon.dart';

/// Gambar destinasi; jika URL kosong/gagal dimuat, tampil ikon kategori.
class DestinationImage extends StatelessWidget {
  const DestinationImage({
    super.key,
    required this.category,
    this.imageUrl,
    this.size = 64,
  });

  final String category;
  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final placeholder = Container(
      width: size,
      height: size,
      color: scheme.primaryContainer,
      child: Icon(categoryIcon(category),
          size: size * 0.5, color: scheme.onPrimaryContainer),
    );
    final url = imageUrl;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: (url == null || url.isEmpty)
          ? placeholder
          : Image.network(
              url,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => placeholder,
            ),
    );
  }
}
