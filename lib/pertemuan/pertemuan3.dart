import 'package:flutter/material.dart';
import 'package:uts_heldina/pages/produk_detail.dart';


class Produkform extends StatefulWidget {
  @override
  _Produkformstate createState() => _Produkformstate();
}

class _Produkformstate extends State<Produkform> {
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  _textboxkodeproduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Kode Produk"),
      controller: _kodeProdukTextboxController,
    );
  }

  _textboxnamaproduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukTextboxController,
    );
  }

  _textboxhargaproduk() {
    return TextField(
      decoration: InputDecoration(labelText: "Harga Produk"),
      controller: _hargaProdukTextboxController,
    );
  }

  _tombolsimpan() {
    return ElevatedButton(
      child: Text('Simpan'),
      onPressed: () {
        String kode_produk = _kodeProdukTextboxController.text;
        String nama_produk = _namaProdukTextboxController.text;
        int harga = int.parse(_hargaProdukTextboxController.text);

        Navigator.of(context).push(
           MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeproduk: kode_produk,
              namaproduk: nama_produk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Color(0xFFFFA2C2),
        title: Text(
          'Pertemuan 3 - Form Produk',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _textboxkodeproduk(),
            _textboxnamaproduk(),
            _textboxhargaproduk(),
            const SizedBox(height: 20),
            _tombolsimpan(),
          ],
        ),
      )
    );
  }
}
