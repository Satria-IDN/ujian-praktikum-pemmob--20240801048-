import 'package:material_ui/material_ui.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';

class HalamanDetailBuku extends StatefulWidget {
  final Book book;
  final Future<void> Function(Book updatedBook) onToggleStatus;

  const HalamanDetailBuku({
    super.key,
    required this.book,
    required this.onToggleStatus,
  });

  @override
  State<HalamanDetailBuku> createState() => _HalamanDetailBukuState();
}

class _HalamanDetailBukuState extends State<HalamanDetailBuku> {
  late Book _book;
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _book = widget.book;
  }

  Future<void> _ubahStatus() async {
    setState(() => _isUpdating = true);
    final updated = _book.toggleReadStatus();
    try {
      await widget.onToggleStatus(updated);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _book = updated;
        _isUpdating = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.statusUpdatedSuccess)),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isUpdating = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.bookDetail} - ${AppConfig.studentNim}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _book.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text('${l10n.author}: ${_book.author}'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('${l10n.readingStatus}: '),
                        Chip(
                          label: Text(_book.isRead ? l10n.read : l10n.notRead),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${l10n.location}: ${_book.latitude.toStringAsFixed(4)}, ${_book.longitude.toStringAsFixed(4)}',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _isUpdating ? null : _ubahStatus,
              icon: _isUpdating
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(_book.isRead ? Icons.undo : Icons.check_circle),
              label: Text(
                _book.isRead ? l10n.markAsUnread : l10n.markAsRead,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
