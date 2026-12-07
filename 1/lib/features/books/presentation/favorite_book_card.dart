import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:flutter/material.dart';

class FavoriteBookCard extends StatelessWidget {
  final Book item;
  final VoidCallback onDeletePressed;

  const FavoriteBookCard({
    super.key,
    required this.item,
    required this.onDeletePressed,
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
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child:
                    item.coverUrl != null
                        ? Image.network(
                          item.coverUrl!,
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
              ),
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
                  ],
                ),
              ),
              IconButton(
                onPressed: onDeletePressed,
                icon: Icon(
                  Icons.delete_outline,
                  color: colorScheme.error,
                ),
                tooltip: 'Delete favorite',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
