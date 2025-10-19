import 'package:flutter/material.dart';
import 'home_page.dart';
import 'add_murojaah_page.dart';
import 'detail_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  List<Map<String, dynamic>> murojaahList = [];

  void _addMurojaah(Map<String, dynamic> newItem) {
    setState(() {
      murojaahList.add(newItem);
      _selectedIndex = 0;
    });
  }

  void _updateStatus(int index, bool value) {
    setState(() {
      murojaahList[index]['selesai'] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      HomePage(murojaahList: murojaahList, onUpdateStatus: _updateStatus),
      AddMurojaahPage(onAdd: _addMurojaah),
      DetailPage(murojaahList: murojaahList),
    ];

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green[700],
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Tambah'),
          BottomNavigationBarItem(icon: Icon(Icons.check), label: 'Selesai'),
        ],
      ),
    );
  }
}
