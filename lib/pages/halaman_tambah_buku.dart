import 'package:material_ui/material_ui.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';
import '../services/lokasi_buku.dart';

class HalamanTambahBuku extends StatefulWidget {
  final int nextId;
  final Future<void> Function(Book book) onSaveBook;

  const HalamanTambahBuku({
    super.key,
    required this.nextId,
    required this.onSaveBook,
  });

  @override
  State<HalamanTambahBuku> createState() => _HalamanTambahBukuState();
}

class _HalamanTambahBukuState extends State<HalamanTambahBuku> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _lokasiBuku = LokasiBuku();

  double _latitude = 0.0;
  double _longitude = 0.0;
  bool _isGettingLocation = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  Future<void> _ambilLokasi() async {
    setState(() => _isGettingLocation = true);
    final result = await _lokasiBuku.ambilLokasi();
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _latitude = result.latitude;
      _longitude = result.longitude;
      _isGettingLocation = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.isFallback ? l10n.locationFallbackUsed : l10n.locationAcquired,
        ),
      ),
    );
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    final newBook = Book(
      id: widget.nextId,
      title: _titleController.text.trim(),
      author: _authorController.text.trim(),
      isRead: false,
      latitude: _latitude,
      longitude: _longitude,
    );

    try {
      await widget.onSaveBook(newBook);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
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
        title: Text('${l10n.addBook} - ${AppConfig.studentNim}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: l10n.title,
                  hintText: l10n.enterBookTitle,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.emptyTitleError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(
                  labelText: l10n.author,
                  hintText: l10n.enterAuthorName,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.emptyAuthorError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.location,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${l10n.coordinates}: ${_latitude.toStringAsFixed(4)}, ${_longitude.toStringAsFixed(4)}',
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: _isGettingLocation ? null : _ambilLokasi,
                        icon: _isGettingLocation
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.my_location),
                        label: Text(l10n.getCurrentLocation),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _isSaving ? null : _simpan,
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.save),
                label: Text(l10n.saveBook),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
