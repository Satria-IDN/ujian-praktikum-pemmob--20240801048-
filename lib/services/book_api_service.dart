import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/book.dart';

class BookApiService {
  Future<List<Book>> fetchInitialBooks() async {
    final response = await http.get(Uri.parse(AppConstants.getBooksEndpoint));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((item) => Book.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    throw Exception('Gagal mengambil data buku (${response.statusCode})');
  }

  Future<Book> addBook(Book book) async {
    final titleWithNim = book.title.contains(AppConstants.studentNim)
        ? book.title
        : '${book.title} - ${AppConstants.studentNim}';

    final payload = {
      'title': titleWithNim,
      'author': book.author,
      'latitude': book.latitude,
      'longitude': book.longitude,
      'userId': 1,
    };

    final response = await http.post(
      Uri.parse(AppConstants.postBookEndpoint),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(payload),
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
    final response = await http.delete(
      Uri.parse(AppConstants.deleteBookEndpoint(id)),
    );
    return response.statusCode == 200 || response.statusCode == 204;
  }
}
