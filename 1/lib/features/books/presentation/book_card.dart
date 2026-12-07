import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final Book item;
  final VoidCallback onSavePressed;

  const BookCard({
    super.key,
    required this.item,
    required this.onSavePressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _BookCover(coverUrl: item.coverUrl),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Author: ${item.authorName}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Author Key: ${item.authorKey}',
                      style: textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'First Publish Year: ${item.firstPublishYear > 0 ? item.firstPublishYear : 'N/A'}',
                      style: textTheme.bodySmall,
                    ),
                    Text(
                      'Editions: ${item.editionCount}',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onSavePressed,
                icon: Icon(
                  Icons.bookmark_add_outlined,
                  color: colorScheme.primary,
                ),
                tooltip: 'Save to favorites',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookCover extends StatelessWidget {
  final String? coverUrl;

  const _BookCover({required this.coverUrl});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child:
          coverUrl != null
              ? Image.network(
                coverUrl!,
                width: 80,
                height: 112,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) => Container(
                      width: 80,
                      height: 112,
                      color: colorScheme.surfaceContainerHighest,
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
              )
              : Container(
                width: 80,
                height: 112,
                color: colorScheme.surfaceContainerHighest,
                child: Icon(
                  Icons.menu_book_outlined,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
    );
  }
}
