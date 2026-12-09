class Book {
  final int id;
  final String title;
  final String author;
  final bool isRead;
  final double latitude;
  final double longitude;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    this.isRead = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final userId = json['userId'] ?? 1;
    final authorText = json['author'] as String?;

    return Book(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?) ?? '',
      author: (authorText != null && authorText.trim().isNotEmpty)
          ? authorText
          : 'Penulis Demo $userId',
      isRead: (json['isRead'] as bool?) ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'isRead': isRead,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  Book copyWith({
    int? id,
    String? title,
    String? author,
    bool? isRead,
    double? latitude,
    double? longitude,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      isRead: isRead ?? this.isRead,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  Book toggleReadStatus() => copyWith(isRead: !isRead);

  static int countReadBooks(List<Book> books) =>
      books.where((book) => book.isRead).length;

  static int countUnreadBooks(List<Book> books) =>
      books.where((book) => !book.isRead).length;
}
