import 'package:flutter/material.dart';
import 'produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({super.key});

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  // Controller untuk menangkap input teks
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Produk'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _textboxKodeProduk(),
              _textboxNamaProduk(),
              _textboxHargaProduk(),
              const SizedBox(height: 20),
              _tombolSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Pemisahan 1: Kode Produk
  Widget _textboxKodeProduk() {
    return TextField(
      controller: _kodeProdukTextboxController,
      decoration: const InputDecoration(labelText: "Kode Produk"),
    );
  }

  // Widget Pemisahan 2: Nama Produk
  Widget _textboxNamaProduk() {
    return TextField(
      controller: _namaProdukTextboxController,
      decoration: const InputDecoration(labelText: "Nama Produk"),
    );
  }

  // Widget Pemisahan 3: Harga Produk
  Widget _textboxHargaProduk() {
    return TextField(
      controller: _hargaProdukTextboxController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(labelText: "Harga"),
    );
  }

  // Widget Pemisahan 4: Tombol Simpan
  Widget _tombolSimpan() {
    return ElevatedButton(
      child: const Text('Simpan'),
      onPressed: () {
        String kodeProduk = _kodeProdukTextboxController.text;
        String namaProduk = _namaProdukTextboxController.text;
        int harga = int.parse(_hargaProdukTextboxController.text);

        // Pindah halaman ke ProdukDetail sambil membawa data
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}