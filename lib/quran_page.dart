import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'quran_view_page.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  bool _loading = true;
  List<dynamic> _surahs = [];
  List<int> _juzList = List.generate(30, (i) => i + 1);

  @override
  void initState() {
    super.initState();
    _fetchSurahs();
  }

  Future<void> _fetchSurahs() async {
    setState(() => _loading = true);
    try {
      final res = await http.get(Uri.parse('https://api.alquran.cloud/v1/surah'));
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        // data ada di body['data']
        setState(() => _surahs = body['data'] ?? []);
      } else {
        debugPrint('Gagal load surah: ${res.statusCode}');
      }
    } catch (e) {
      debugPrint('Error fetch surah: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[700],
          title: const Center(
            child: Text(
              'Al-Qur\'an',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            labelStyle: TextStyle(
             fontWeight: FontWeight.bold,
             fontSize: 16,
            ),
            tabs: [
                Tab(text: 'Surah'),
                Tab(text: 'Juz'),
            ],
         ),
        ),
        body: TabBarView(
          children: [
            // Tab Surah
            _loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: _surahs.length,
                    itemBuilder: (context, i) {
                      final s = _surahs[i];
                      final num = s['number'];
                      final name = s['englishName'];
                      final ayatCount = s['numberOfAyahs'];
                      final arName = s['name'];
                      return Card(
                        child: ListTile(
                          title: Text('$num. $name ($arName)', style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('Ayat: $ayatCount'),
                          onTap: () {
                            // buka page detail surah
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => QuranViewPage.fromSurah(number: num, name: name),
                              ),
                            );
                          },
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(height: 6),
                  ),

            // Tab Juz
            ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: _juzList.length,
              itemBuilder: (context, index) {
                final juzNo = _juzList[index];
                return Card(
                  child: ListTile(
                    title: Text('Juz $juzNo', style: const TextStyle(fontWeight: FontWeight.bold)),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuranViewPage.fromJuz(juz: juzNo),
                        ),
                      );
                    },
                  ),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 6),
            ),
          ],
        ),
      ),
    );
  }
}
