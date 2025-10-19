import 'package:flutter/material.dart';

class AddMurojaahPage extends StatefulWidget {
  final Function(Map<String, dynamic>) onAdd;

  const AddMurojaahPage({super.key, required this.onAdd});

  @override
  State<AddMurojaahPage> createState() => _AddMurojaahPageState();
}

class _AddMurojaahPageState extends State<AddMurojaahPage> {
  final _formKey = GlobalKey<FormState>();
  final _surahController = TextEditingController();
  final _ayatController = TextEditingController();
  final _catatanController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newItem = {
        'surah': _surahController.text,
        'ayat': _ayatController.text,
        'catatan': _catatanController.text,
        'selesai': false,
      };

      widget.onAdd(newItem);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan berhasil ditambahkan!')),
      );
      _surahController.clear();
      _ayatController.clear();
      _catatanController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Center(
          child: Text(
            'Tambah Catatan Murojaah',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _surahController,
                decoration: InputDecoration(
                  labelText: 'Nama Surah',
                  prefixIcon: const Icon(Icons.menu_book, color: Colors.green),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Masukkan nama surah' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ayatController,
                decoration: InputDecoration(
                  labelText: 'Ayat',
                  prefixIcon: const Icon(Icons.format_list_numbered, color: Colors.green),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) => value!.isEmpty ? 'Masukkan ayat' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _catatanController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Catatan Tambahan',
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.note_alt, color: Colors.green),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                ),
                onPressed: _submitForm,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Simpan Catatan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
