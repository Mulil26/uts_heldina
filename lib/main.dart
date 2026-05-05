import 'package:flutter/material.dart';
import 'package:uts_heldina/pages/dashboard.dart';
import 'package:uts_heldina/pages/profile.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Widget> _pages = [DashboardPage(), ProfilePage()];
  var currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS - Heldina Anasthasya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: _pages[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            // Beranda
            SalomonBottomBarItem(
              icon: Icon(Icons.list),
              title: Text('Pertemuan'),
              selectedColor: Colors.pink,
            ),

            // Profile
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text('Profile'),
              selectedColor: Colors.pink,
            ),
          ],
        ),
      ),
    );
  }
}
