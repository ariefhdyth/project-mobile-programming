import 'package:flutter/material.dart';

class TambahDistribusiScreen extends StatefulWidget {
  const TambahDistribusiScreen({super.key});

  @override
  State<TambahDistribusiScreen> createState() => _TambahDistribusiScreenState();
}

class _TambahDistribusiScreenState extends State<TambahDistribusiScreen> {
  // Controller untuk input field
  final _tujuanController = TextEditingController();
  final _produkController = TextEditingController();
  final _jumlahController = TextEditingController();

  @override
  void dispose() {
    _tujuanController.dispose();
    _produkController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catat Distribusi Baru'),
        backgroundColor: Colors.orange.shade200, // Menyesuaikan tema distribusi
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Detail Pengiriman / Penjualan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Input Nama Toko / Tujuan
            TextField(
              controller: _tujuanController,
              decoration: const InputDecoration(
                labelText: 'Nama Toko / Tujuan Agen',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.store),
              ),
            ),
            const SizedBox(height: 16),

            // Input Nama Produk yang dikirim
            TextField(
              controller: _produkController,
              decoration: const InputDecoration(
                labelText: 'Nama Produk',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.shopping_bag),
              ),
            ),
            const SizedBox(height: 16),

            // Input Jumlah yang dikirim
            TextField(
              controller: _jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah yang Dikirim (Pcs/Bungkus)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.local_shipping),
              ),
            ),
            const SizedBox(height: 32),

            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  String tujuan = _tujuanController.text;
                  String produk = _produkController.text;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Mendistribusikan $produk ke $tujuan'),
                    ),
                  );

                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Simpan & Kirim',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
