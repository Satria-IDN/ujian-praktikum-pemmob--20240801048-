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
    final rawUserId = json['userId'] ?? 1;
    final parsedAuthor = (json['author'] is String &&
            (json['author'] as String).trim().isNotEmpty)
        ? json['author'] as String
        : 'Penulis Demo $rawUserId';

    return Book(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?) ?? '',
      author: parsedAuthor,
      isRead: (json['isRead'] as bool?) ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson({int userId = 1}) {
    return {
      'id': id,
      'title': title,
      'author': author,
      'isRead': isRead,
      'latitude': latitude,
      'longitude': longitude,
      'userId': userId,
    };
  }

  Map<String, dynamic> toPostJson({int userId = 1}) {
    return {
      'title': title,
      'author': author,
      'latitude': latitude,
      'longitude': longitude,
      'userId': userId,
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

  /// Mengubah status baca buku (false -> true atau true -> false).
  Book toggleReadStatus() => copyWith(isRead: !isRead);

  /// Menghitung jumlah buku yang sudah dibaca dalam daftar.
  static int countReadBooks(List<Book> books) {
    return books.where((book) => book.isRead).length;
  }

  /// Menghitung jumlah buku yang belum dibaca dalam daftar.
  static int countUnreadBooks(List<Book> books) {
    return books.where((book) => !book.isRead).length;
  }
}
