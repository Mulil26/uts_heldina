import 'package:flutter/material.dart';

class ColumnRow extends StatelessWidget{


  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA2C2),
        title: Text(
          'Pertemuan 2 - Row & Column',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 25,
          children: [
            Row(
              spacing: 25,
              children: [
                Text('Row1'),
                Text('Row2'),
                Text('Row3'),
                Text('Row4'),
              ],
            ),

            Text('Kolom1'),
            Text('Kolom2'),
            Text('Kolom3'),
            Text('Kolom4'),
          ],
        ),
      ),
    );
  }
}
