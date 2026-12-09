import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';
import '../services/api_buku.dart';
import '../services/database_buku.dart';
import 'halaman_detail_buku.dart';
import 'halaman_ringkasan.dart';
import 'halaman_tambah_buku.dart';

class HalamanKatalog extends StatefulWidget {
  final bool isDarkMode;
  final Locale currentLocale;
  final VoidCallback onToggleTheme;
  final ValueChanged<Locale> onChangeLocale;
  final List<Book>? initialBooks;

  const HalamanKatalog({
    super.key,
    required this.isDarkMode,
    required this.currentLocale,
    required this.onToggleTheme,
    required this.onChangeLocale,
    this.initialBooks,
  });

  @override
  State<HalamanKatalog> createState() => _HalamanKatalogState();
}

class _HalamanKatalogState extends State<HalamanKatalog> {
  final _api = ApiBuku();
  final _database = DatabaseBuku();

  StreamSubscription<List<Book>>? _booksSub;
  List<Book> _books = [];
  bool _isLoading = false;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    if (widget.initialBooks != null) {
      _books = List.of(widget.initialBooks!);
    } else {
      _muatBuku();
    }
  }

  @override
  void dispose() {
    _booksSub?.cancel();
    super.dispose();
  }

  Future<void> _muatBuku() async {
    setState(() => _isLoading = true);
    try {
      final data = await _database.loadOrSyncBooks(_api);
      if (!mounted) return;
      setState(() {
        _books = data;
        _isLoading = false;
      });

      await _booksSub?.cancel();
      _booksSub = _database.watchBooks().listen(
        (liveBooks) {
          if (!mounted) return;
          setState(() => _books = liveBooks);
        },
        onError: (Object e) => debugPrint('Firestore stream error: $e'),
      );
    } catch (e) {
      debugPrint('Firestore sync error: $e');
      try {
        final fallbackData = await _api.fetchInitialBooks();
        if (!mounted) return;
        setState(() {
          _books = fallbackData;
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Firestore error: $e')),
        );
      } catch (_) {
        if (!mounted) return;
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memuat data: $e')),
        );
      }
    }
  }

  int _idBerikutnya() {
    if (_books.isEmpty) return 1;
    return _books.map((b) => b.id).reduce((a, b) => a > b ? a : b) + 1;
  }

  Future<void> _tambahBuku(Book book) async {
    final created = await _api.addBook(book);
    await _database.saveBook(created);

    if (!mounted) return;
    setState(() {
      if (!_books.any((b) => b.id == created.id)) {
        _books.add(created);
      }
    });
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.bookAddedSuccess)),
    );
  }

  Future<void> _ubahStatusBuku(Book updatedBook) async {
    await _database.updateReadStatus(updatedBook.id, updatedBook.isRead);

    if (!mounted) return;
    setState(() {
      final index = _books.indexWhere((b) => b.id == updatedBook.id);
      if (index != -1) _books[index] = updatedBook;
    });
  }

  Future<void> _hapusBuku(Book book) async {
    setState(() => _isLoading = true);
    try {
      await _api.deleteBook(book.id);
      await _database.deleteBook(book.id);

      if (!mounted) return;
      setState(() {
        _books.removeWhere((b) => b.id == book.id);
        _isLoading = false;
      });
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.bookDeletedSuccess)),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _bukaHalamanTambah() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HalamanTambahBuku(
          nextId: _idBerikutnya(),
          onSaveBook: _tambahBuku,
        ),
      ),
    );
  }

  Future<void> _bukaHalamanDetail(Book book) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HalamanDetailBuku(
          book: book,
          onToggleStatus: _ubahStatusBuku,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pageTitle =
        _selectedTab == 0 ? l10n.bookCatalog : l10n.summaryAndSettings;

    return Scaffold(
      appBar: AppBar(
        title: Text('$pageTitle - ${AppConfig.studentNim}'),
        actions: [
          if (_selectedTab == 0 && widget.initialBooks == null)
            IconButton(
              tooltip: l10n.refresh,
              icon: const Icon(Icons.refresh),
              onPressed: _muatBuku,
            ),
          IconButton(
            tooltip: l10n.darkMode,
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: _selectedTab == 0
          ? _buildGridKatalog(l10n)
          : HalamanRingkasan(
              books: _books,
              isDarkMode: widget.isDarkMode,
              currentLocale: widget.currentLocale,
              onToggleTheme: widget.onToggleTheme,
              onChangeLocale: widget.onChangeLocale,
            ),
      floatingActionButton: _selectedTab == 0
          ? FloatingActionButton(
              tooltip: l10n.addBook,
              onPressed: _bukaHalamanTambah,
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) => setState(() => _selectedTab = index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.grid_view),
            label: l10n.catalogTab,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bar_chart),
            label: l10n.summaryTab,
          ),
        ],
      ),
    );
  }

  Widget _buildGridKatalog(AppLocalizations l10n) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_books.isEmpty) {
      return Center(child: Text(l10n.noBooksFound));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemCount: _books.length,
      itemBuilder: (context, index) {
        final book = _books[index];
        return Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _bukaHalamanDetail(book),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        book.isRead ? Icons.check_circle : Icons.book_outlined,
                        size: 20,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      IconButton(
                        tooltip: l10n.delete,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(Icons.delete_outline, size: 20),
                        onPressed: () => _hapusBuku(book),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .secondary
                          .withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      book.isRead ? l10n.read : l10n.notRead,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
