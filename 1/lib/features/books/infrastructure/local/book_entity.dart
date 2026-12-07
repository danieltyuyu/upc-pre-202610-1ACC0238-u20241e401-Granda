class BookEntity {
  final String bookKey;
  final String title;
  final String authorName;
  final String authorKey;
  final int firstPublishYear;
  final int editionCount;
  final int? coverI;

  const BookEntity({
    required this.bookKey,
    required this.title,
    required this.authorName,
    required this.authorKey,
    required this.firstPublishYear,
    required this.editionCount,
    this.coverI,
  });

  Map<String, dynamic> toMap() {
    return {
      'book_key': bookKey,
      'title': title,
      'author_name': authorName,
      'author_key': authorKey,
      'first_publish_year': firstPublishYear,
      'edition_count': editionCount,
      'cover_i': coverI,
    };
  }

  factory BookEntity.fromMap(Map<String, dynamic> map) {
    return BookEntity(
      bookKey: map['book_key'] as String,
      title: map['title'] as String,
      authorName: map['author_name'] as String,
      authorKey: map['author_key'] as String,
      firstPublishYear: map['first_publish_year'] as int,
      editionCount: map['edition_count'] as int,
      coverI: map['cover_i'] as int?,
    );
  }
}
