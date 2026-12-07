class Book {
  final String key;
  final String title;
  final String authorName;
  final String authorKey;
  final int firstPublishYear;
  final int editionCount;
  final int? coverI;

  const Book({
    required this.key,
    required this.title,
    required this.authorName,
    required this.authorKey,
    required this.firstPublishYear,
    required this.editionCount,
    this.coverI,
  });

  String? get coverUrl =>
      coverI != null ? 'https://covers.openlibrary.org/b/id/$coverI-L.jpg' : null;
}
