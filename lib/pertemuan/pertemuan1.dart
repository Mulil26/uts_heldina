import 'package:flutter/material.dart';

class HelloWord extends StatelessWidget{

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA2C2),
        title: Text(
          'Pertemuan 1 - Hello Word',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
          child : Text('Hello Guys')),
    );
  }
}
