import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class QuranViewPage extends StatefulWidget {
  final int? surahNumber;
  final int? juzNumber;
  final String? title;

  const QuranViewPage._({super.key, this.surahNumber, this.juzNumber, this.title});

  // factory untuk buka berdasarkan surah
  factory QuranViewPage.fromSurah({required int number, required String name}) {
    return QuranViewPage._(surahNumber: number, title: 'Surah $number - $name');
  }

  // factory untuk buka berdasarkan juz
  factory QuranViewPage.fromJuz({required int juz}) {
    return QuranViewPage._(juzNumber: juz, title: 'Juz $juz');
  }

  @override
  State<QuranViewPage> createState() => _QuranViewPageState();
}

class _QuranViewPageState extends State<QuranViewPage> {
  bool _loading = true;
  List<dynamic> _ayahs = [];
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    setState(() {
      _loading = true;
      _error = '';
      _ayahs = [];
    });

    try {
      Uri uri;
      if (widget.surahNumber != null) {
        // endpoint: /v1/surah/{surah}
        uri = Uri.parse('https://api.alquran.cloud/v1/surah/${widget.surahNumber}');
      } else if (widget.juzNumber != null) {
        // endpoint: /v1/juz/{juz}/quran-uthmani  (edition optional)
        uri = Uri.parse('https://api.alquran.cloud/v1/juz/${widget.juzNumber}/quran-uthmani');
      } else {
        throw Exception('No surah or juz provided');
      }

      final res = await http.get(uri);
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        // response structure: { status: "OK", data: { ... } }
        if (widget.surahNumber != null) {
          final data = body['data'];
          final ayahs = data['ayahs'] as List<dynamic>;
          setState(() => _ayahs = ayahs);
        } else {
          // juz: body['data']['ayahs']
          final data = body['data'];
          final ayahs = data['ayahs'] as List<dynamic>;
          setState(() => _ayahs = ayahs);
        }
      } else {
        setState(() => _error = 'Gagal memuat: ${res.statusCode}');
      }
    } catch (e) {
      setState(() => _error = 'Terjadi kesalahan: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  Widget _buildAyahCard(dynamic ayah) {
    final numberInSurah = ayah['numberInSurah'] ?? ayah['number'];
    final text = ayah['text'] ?? ayah['aya'] ?? '';
    // translations may be inside ayah['edition'] or not available in endpoint used
    String translation = '';
    if (ayah.containsKey('edition')) {
      translation = ayah['edition']['englishName'] ?? '';
    }
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Ayah $numberInSurah', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(text, textAlign: TextAlign.right, style: const TextStyle(fontSize: 22)),
            if (translation.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(translation, style: const TextStyle(color: Colors.black87)),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.title ?? 'Al-Qur\'an';
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: Center(
          child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error.isNotEmpty
              ? Center(child: Text(_error))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _ayahs.length,
                  itemBuilder: (context, i) {
                    final ayah = _ayahs[i];
                    return _buildAyahCard(ayah);
                  },
                ),
    );
  }
}
