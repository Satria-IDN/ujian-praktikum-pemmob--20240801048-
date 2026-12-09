import 'package:cloud_firestore/cloud_firestore.dart';
import '../config.dart';
import '../models/book.dart';
import 'api_buku.dart';

class DatabaseBuku {
  CollectionReference<Map<String, dynamic>> get _books =>
      FirebaseFirestore.instance.collection(AppConfig.booksCollection);

  List<Book> _parseDocs(QuerySnapshot<Map<String, dynamic>> snapshot) {
    final list = snapshot.docs.map((doc) {
      final data = Map<String, dynamic>.from(doc.data());
      data['id'] ??= int.tryParse(doc.id) ?? doc.id.hashCode.abs();
      return Book.fromJson(data);
    }).toList();
    list.sort((a, b) => a.id.compareTo(b.id));
    return list;
  }

  Future<List<Book>> getBooks() async {
    final snapshot = await _books.get();
    return _parseDocs(snapshot);
  }

  Stream<List<Book>> watchBooks() {
    return _books.snapshots().map(_parseDocs);
  }

  Future<void> saveBook(Book book) async {
    await _books.doc(book.id.toString()).set(book.toJson());
  }

  Future<void> updateReadStatus(int id, bool isRead) async {
    await _books.doc(id.toString()).set(
      {'isRead': isRead},
      SetOptions(merge: true),
    );
  }

  Future<void> deleteBook(int id) async {
    final snapshot = await _books.where('id', isEqualTo: id).get();
    if (snapshot.docs.isNotEmpty) {
      for (final doc in snapshot.docs) {
        await doc.reference.delete();
      }
    } else {
      await _books.doc(id.toString()).delete();
    }
  }

  Future<List<Book>> loadOrSyncBooks(ApiBuku api) async {
    final saved = await getBooks();
    if (saved.isNotEmpty) return saved;

    final initial = await api.fetchInitialBooks();
    for (final book in initial) {
      await saveBook(book);
    }
    return initial;
  }
}
