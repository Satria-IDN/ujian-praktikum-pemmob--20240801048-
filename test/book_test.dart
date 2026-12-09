import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/models/book.dart';

void main() {
  group('Unit Test Model Book.fromJson', () {
    test('konversi JSON API menjadi Book dengan nilai default', () {
      final json = {
        'userId': 3,
        'id': 1,
        'title': 'sunt aut facere repellat',
      };

      final book = Book.fromJson(json);

      expect(book.id, 1);
      expect(book.title, 'sunt aut facere repellat');
      expect(book.author, 'Penulis Demo 3');
      expect(book.isRead, false);
      expect(book.latitude, 0.0);
      expect(book.longitude, 0.0);
    });

    test('konversi JSON lengkap menjadi Book', () {
      final json = {
        'id': 10,
        'title': 'Laskar Pelangi - 20240801048',
        'author': 'Andrea Hirata',
        'isRead': true,
        'latitude': -6.1859,
        'longitude': 106.7800,
      };

      final book = Book.fromJson(json);

      expect(book.id, 10);
      expect(book.title, 'Laskar Pelangi - 20240801048');
      expect(book.author, 'Andrea Hirata');
      expect(book.isRead, true);
      expect(book.latitude, -6.1859);
      expect(book.longitude, 106.7800);
    });
  });

  group('Unit Test Logika Status Baca', () {
    test('mengubah status isRead dari false ke true', () {
      const book = Book(
        id: 1,
        title: 'Bumi Manusia',
        author: 'Pramoedya Ananta Toer',
        isRead: false,
      );

      final updatedBook = book.toggleReadStatus();

      expect(updatedBook.isRead, true);
    });

    test('menghitung jumlah buku yang sudah dan belum dibaca', () {
      const books = [
        Book(id: 1, title: 'Buku 1', author: 'Penulis 1', isRead: true),
        Book(id: 2, title: 'Buku 2', author: 'Penulis 2', isRead: false),
        Book(id: 3, title: 'Buku 3', author: 'Penulis 3', isRead: true),
      ];

      expect(Book.countReadBooks(books), 2);
      expect(Book.countUnreadBooks(books), 1);
    });
  });
}
