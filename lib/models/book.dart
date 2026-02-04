class Book {
  final String id;
  final Map<String, String> titles; // Localized titles: {'en': '...', 'kk': '...', 'ru': '...'}
  final Map<String, String> authors; // Localized authors
  final Map<String, String> descriptions; // Localized descriptions
  final String imageUrl;
  final String content;
  final String genre;
  final List<String> favoriteBy;

  Book({
    required this.id,
    required this.titles,
    required this.authors,
    required this.descriptions,
    required this.imageUrl,
    required this.genre,
    this.content = '...',
    this.favoriteBy = const [],
  });

  String get localizedTitle => titles[currentLang] ?? titles['en'] ?? '';
  String get localizedAuthor => authors[currentLang] ?? authors['en'] ?? '';
  String get localizedDescription => descriptions[currentLang] ?? descriptions['en'] ?? '';

  static String currentLang = 'ru';

  factory Book.fromMap(Map<String, dynamic> data, String id) {
    return Book(
      id: id,
      titles: Map<String, String>.from(data['titles'] ?? {}),
      authors: Map<String, String>.from(data['authors'] ?? {}),
      descriptions: Map<String, String>.from(data['descriptions'] ?? {}),
      imageUrl: data['imageUrl'] ?? '',
      content: data['content'] ?? '',
      genre: data['genre'] ?? 'Other',
      favoriteBy: List<String>.from(data['favoriteBy'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'titles': titles,
      'authors': authors,
      'descriptions': descriptions,
      'imageUrl': imageUrl,
      'content': content,
      'genre': genre,
      'favoriteBy': favoriteBy,
    };
  }
}
