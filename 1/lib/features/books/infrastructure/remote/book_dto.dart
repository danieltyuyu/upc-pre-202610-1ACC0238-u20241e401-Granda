class BookDto {
  final String key;
  final String title;
  final String authorName;
  final String authorKey;
  final int firstPublishYear;
  final int editionCount;
  final int? coverI;

  const BookDto({
    required this.key,
    required this.title,
    required this.authorName,
    required this.authorKey,
    required this.firstPublishYear,
    required this.editionCount,
    this.coverI,
  });

  factory BookDto.fromJson(Map<String, dynamic> json) {
    final rawAuthorNames = json['author_name'];
    final authorName =
        rawAuthorNames is List && rawAuthorNames.isNotEmpty
            ? rawAuthorNames.map((e) => e.toString()).join(', ')
            : 'Unknown Author';

    final rawAuthorKeys = json['author_key'];
    final authorKey =
        rawAuthorKeys is List && rawAuthorKeys.isNotEmpty
            ? rawAuthorKeys.map((e) => e.toString()).join(', ')
            : 'N/A';

    return BookDto(
      key: (json['key'] ?? '').toString(),
      title: (json['title'] ?? 'Untitled').toString(),
      authorName: authorName,
      authorKey: authorKey,
      firstPublishYear:
          json['first_publish_year'] is int
              ? json['first_publish_year'] as int
              : int.tryParse(json['first_publish_year']?.toString() ?? '') ?? 0,
      editionCount:
          json['edition_count'] is int
              ? json['edition_count'] as int
              : int.tryParse(json['edition_count']?.toString() ?? '') ?? 0,
      coverI:
          json['cover_i'] is int
              ? json['cover_i'] as int
              : int.tryParse(json['cover_i']?.toString() ?? ''),
    );
  }
}
