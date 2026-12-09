import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';
import '../models/book.dart';

class ApiBuku {
  Future<List<Book>> fetchInitialBooks() async {
    final response = await http.get(Uri.parse(AppConfig.getBooksUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((item) => Book.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    throw Exception('Gagal mengambil data buku (${response.statusCode})');
  }

  Future<Book> addBook(Book book) async {
    final titleWithNim = book.title.contains(AppConfig.studentNim)
        ? book.title
        : '${book.title} - ${AppConfig.studentNim}';

    final response = await http.post(
      Uri.parse(AppConfig.postBookUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
        'title': titleWithNim,
        'author': book.author,
        'latitude': book.latitude,
        'longitude': book.longitude,
        'userId': 1,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final returnedId = (data['id'] as num?)?.toInt() ?? book.id;
      return book.copyWith(
        id: book.id > 0 ? book.id : returnedId,
        title: titleWithNim,
      );
    }
    throw Exception('Gagal menambahkan buku (${response.statusCode})');
  }

  Future<bool> deleteBook(int id) async {
    final response = await http.delete(Uri.parse(AppConfig.deleteBookUrl(id)));
    return response.statusCode == 200 || response.statusCode == 204;
  }
}
