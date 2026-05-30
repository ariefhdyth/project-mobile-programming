import 'package:flutter/material.dart';

class TambahProduksiScreen extends StatefulWidget {
  const TambahProduksiScreen({super.key});

  @override
  State<TambahProduksiScreen> createState() => _TambahProduksiScreenState();
}

class _TambahProduksiScreenState extends State<TambahProduksiScreen> {
  // Controller untuk mengambil data dari Input Field
  final _namaProdukController = TextEditingController();
  final _jumlahController = TextEditingController();
  final _tanggalController = TextEditingController();

  @override
  void dispose() {
    // Jangan lupa dispose controller untuk menghindari kebocoran memori (memory leak)
    _namaProdukController.dispose();
    _jumlahController.dispose();
    _tanggalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catat Produksi Baru'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Isi Detail Produksi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Input Nama Produk
            TextField(
              controller: _namaProdukController,
              decoration: const InputDecoration(
                labelText: 'Nama Produk',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.shopping_bag),
              ),
            ),
            const SizedBox(height: 16),

            // Input Jumlah
            TextField(
              controller: _jumlahController,
              keyboardType:
                  TextInputType.number, // Memunculkan keyboard angka saja
              decoration: const InputDecoration(
                labelText: 'Jumlah Produksi (Pcs/Bungkus)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.production_quantity_limits),
              ),
            ),
            const SizedBox(height: 16),

            // Input Tanggal
            TextField(
              controller: _tanggalController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Produksi (DD/MM/YYYY)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
            ),
            const SizedBox(height: 32),

            // Tombol Simpan
            SizedBox(
              width: double.infinity, // Membuat tombol selebar layar
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Aksi sementara saat tombol simpan diklik
                  String nama = _namaProdukController.text;
                  String jumlah = _jumlahController.text;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Menyimpan data dummy: $nama ($jumlah pcs)',
                      ),
                    ),
                  );

                  // Kembali ke halaman sebelumnya setelah simpan
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Simpan Catatan',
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
