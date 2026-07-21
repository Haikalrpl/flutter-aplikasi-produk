import 'package:flutter/material.dart';
import 'produk_detail.dart';
import 'produk_form.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                // Navigasi ke Form Tambah Produk saat tombol '+' diklik
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProdukForm(),
                  ),
                );
              },
            ),
          )
        ],
      ),
      body: ListView(
        children: const [
          // Item Produk 1
          ItemProduk(
            kodeProduk: 'A001',
            namaProduk: 'Kulkas',
            harga: 2500000,
          ),
          // Item Produk 2
          ItemProduk(
            kodeProduk: 'A002',
            namaProduk: 'TV',
            harga: 5000000,
          ),
          // Item Produk 3
          ItemProduk(
            kodeProduk: 'A003',
            namaProduk: 'Mesin Cuci',
            harga: 1500000,
          ),
        ],
      ),
    );
  }
}

// Widget khusus untuk komponen item di dalam ListView
class ItemProduk extends StatelessWidget {
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  const ItemProduk({
    super.key,
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Ketika item diklik, pindah ke halaman ProdukDetail
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              harga: harga,
            ),
          ),
        );
      },
      child: Card(
        child: ListTile(
          title: Text(namaProduk),
          subtitle: Text('Rp. ${harga.toString()}'),
        ),
      ),
    );
  }
}