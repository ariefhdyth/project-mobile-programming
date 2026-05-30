import 'package:flutter/material.dart';
import 'tambah_produksi_screen.dart';

class ProduksiScreen extends StatelessWidget {
  const ProduksiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy (palsu) untuk melihat desain UI
    final List<Map<String, String>> riwayatProduksi = [
      {
        'produk': 'Keripik Pisang Manis',
        'jumlah': '50 Bungkus',
        'tanggal': '30 Mei 2026',
        'status': 'Selesai',
      },
      {
        'produk': 'Keripik Singkong Balado',
        'jumlah': '100 Bungkus',
        'tanggal': '29 Mei 2026',
        'status': 'Diproses',
      },
    ];

    return Scaffold(
      // Kita pakai Scaffold lagi di sini khusus agar bisa meletakkan tombol mengambang (FAB)
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: riwayatProduksi.length,
        itemBuilder: (context, index) {
          final data = riwayatProduksi[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.teal,
                child: Icon(Icons.inventory_2, color: Colors.white),
              ),
              title: Text(
                data['produk']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Jumlah: ${data['jumlah']} \nTanggal: ${data['tanggal']}',
              ),
              trailing: Chip(
                label: Text(
                  data['status']!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: data['status'] == 'Selesai'
                    ? Colors.green.shade100
                    : Colors.orange.shade100,
                side: BorderSide.none,
              ),
              isThreeLine: true,
            ),
          );
        },
      ),

      // Tombol Tambah Produksi (Floating Action Button)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TambahProduksiScreen(),
            ),
          );
        },
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
