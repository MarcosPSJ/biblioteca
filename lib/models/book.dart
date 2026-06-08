class Book {
  const Book({
    required this.key,
    required this.title,
    required this.authors,
    required this.firstPublishYear,
    required this.coverId,
    required this.subjects,
    required this.editionCount,
  });

  final String key;
  final String title;
  final List<String> authors;
  final int? firstPublishYear;
  final int? coverId;
  final List<String> subjects;
  final int editionCount;

  String get authorText => authors.isEmpty ? 'Autor desconhecido' : authors.join(', ');

  String get yearText => firstPublishYear == null ? 'Ano não informado' : '$firstPublishYear';

  String get subjectText => subjects.isEmpty ? 'Sem categorias informadas' : subjects.join(' • ');

  String get coverUrl {
    if (coverId == null) return '';
    return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
  }

  factory Book.fromOpenLibrary(Map<String, dynamic> json) {
    final rawAuthors = json['author_name'];
    final rawSubjects = json['subject'];

    final authors = rawAuthors is List
        ? rawAuthors.whereType<String>().take(3).toList()
        : <String>[];

    final subjects = rawSubjects is List
        ? rawSubjects.whereType<String>().take(4).toList()
        : <String>[];

    final title = (json['title'] as String?)?.trim();
    final fallbackTitle = title == null || title.isEmpty ? 'Livro sem título' : title;

    return Book(
      key: (json['key'] as String?) ?? fallbackTitle,
      title: fallbackTitle,
      authors: authors,
      firstPublishYear: json['first_publish_year'] is int ? json['first_publish_year'] as int : null,
      coverId: json['cover_i'] is int ? json['cover_i'] as int : null,
      subjects: subjects,
      editionCount: json['edition_count'] is int ? json['edition_count'] as int : 0,
    );
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      key: json['key'] as String,
      title: json['title'] as String,
      authors: (json['authors'] as List<dynamic>).whereType<String>().toList(),
      firstPublishYear: json['firstPublishYear'] as int?,
      coverId: json['coverId'] as int?,
      subjects: (json['subjects'] as List<dynamic>).whereType<String>().toList(),
      editionCount: json['editionCount'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'title': title,
      'authors': authors,
      'firstPublishYear': firstPublishYear,
      'coverId': coverId,
      'subjects': subjects,
      'editionCount': editionCount,
    };
  }
}
