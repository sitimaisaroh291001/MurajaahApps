import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> murojaahList;
  final Function(int, bool) onUpdateStatus;

  const HomePage({
    super.key,
    required this.murojaahList,
    required this.onUpdateStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Center(
          child: Text(
            'Catatan Murojaah',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
      body: murojaahList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada catatan murojaah.\nTambahkan dari tab "Tambah".',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: murojaahList.length,
              itemBuilder: (context, index) {
                final item = murojaahList[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: item['selesai'],
                      activeColor: Colors.green[700],
                      onChanged: (bool? value) {
                        onUpdateStatus(index, value!);
                      },
                    ),
                    title: Text(
                      item['surah'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: item['selesai']
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: Text(
                      'Ayat: ${item['ayat']}\n${item['catatan']}',
                      style: const TextStyle(height: 1.4),
                    ),
                    trailing: Icon(
                      item['selesai']
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: item['selesai']
                          ? Colors.green[700]
                          : Colors.grey[400],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
