import 'package:flutter/material.dart';
import 'ui/produk_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Produk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 13, 106, 182),
        ),
        
        // MENGUBAH BACKGROUND SELURUH SCALFFOLD JADI PUTIH
        scaffoldBackgroundColor: Colors.white,

        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 13, 106, 182),
          foregroundColor: Colors.white,
        ),
      ),
      home: const ProdukPage(),
    );
  }
}