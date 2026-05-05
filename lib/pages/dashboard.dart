import 'package:flutter/material.dart';
import 'package:uts_heldina/pertemuan/pertemuan1.dart';
import 'package:uts_heldina/pertemuan/pertemuan2.dart';
import 'package:uts_heldina/pertemuan/pertemuan3.dart';
import 'package:uts_heldina/pertemuan/pertemuan4.dart';
import 'package:uts_heldina/pertemuan/pertemuan5.dart';
import 'package:uts_heldina/pertemuan/pertemuan6.dart';
import 'package:uts_heldina/pertemuan/pertemuan7.dart';
// import 'package:mobileprogramming_pertemuan6/pertemuan/pertemuan8.dart';

class DashboardPage extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {
      "title": "Pertemuan 1",
      "subtitle": "Hello Word",
      "icon": Icons.auto_stories,
      "color": Colors.red,
      "page": HelloWord(),
    },
    {
      "title": "Pertemuan 2",
      "subtitle": "Column & Row",
      "icon": Icons.auto_stories,
      "color": Colors.deepOrange,
      "page": ColumnRow(),
    },
    {
      "title": "Pertemuan 3",
      "subtitle": "Form Produk",
      "icon": Icons.auto_stories,
      "color": Colors.orange,
      "page": Produkform(),
    },
    {
      "title": "Pertemuan 4",
      "subtitle": "Form Pekerjaan",
      "icon": Icons.auto_stories,
      "color": Colors.yellow,
      "page": Alertform(onAddJob: (String p1) {  }, jobs: [], onDelete: (int p1) {  }, onRespond: (int p1) {  },),
    },
    {
      "title": "Pertemuan 5",
      "subtitle": "ListView",
      "icon": Icons.auto_stories,
      "color": Colors.green,
      "page": ListPage(),
    },
    {
      "title": "Pertemuan 6",
      "subtitle": "Form CheckBox",
      "icon": Icons.auto_stories,
      "color": Colors.lightBlueAccent,
      "page": CheckboxPage(),
    },
    {
      "title": "Pertemuan 7",
      "subtitle": "Form Radio Button",
      "icon": Icons.auto_stories,
      "color": Colors.blueAccent,
      "page": RadiobuttonPage(),
    },
    // {
    //   "title": "Pertemuan 8",
    //   "icon": Icons.auto_stories,
    //   "color": Colors.red,
    //   "page": SwitchPage(),
    // },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: AppBar(
          elevation: 0,
          backgroundColor: Color(0xFFFFA2C2),
          flexibleSpace: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Icon(Icons.menu_book, size: 40, color: Colors.white),
                      SizedBox(width: 12),
                      Text(
                        'Mobile Programming',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Dosen Pengampu: Nafiah, S.Kom, M.Kom',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                  Text(
                    'Hari/ Jam Kuliah: Sabtu, 11:00 – 12:40',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),



      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: menuItems.length,
            itemBuilder: (context, index) {
              final item = menuItems[index];
              return _buildMenuCard(
                context,
                title: item['title'],
                subtitle:item ['subtitle'],
                icon: item['icon'],
                color: item['color'],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => item['page']),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
      }) {
    return Card(
      color: Colors.white, // ganti sesuai keinginan
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 32, color: color),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 0),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600],fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
