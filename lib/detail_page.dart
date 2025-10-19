import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final List<Map<String, dynamic>> murojaahList;

  const DetailPage({super.key, required this.murojaahList});

  @override
  Widget build(BuildContext context) {
    final selesaiList =
        murojaahList.where((item) => item['selesai'] == true).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Center(
          child: Text(
            'Catatan yang Selesai',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
      body: selesaiList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada murojaah yang selesai.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: selesaiList.length,
              itemBuilder: (context, index) {
                final item = selesaiList[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      item['surah'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'Ayat: ${item['ayat']}\n${item['catatan']}',
                      style: const TextStyle(height: 1.4),
                    ),
                    trailing: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
