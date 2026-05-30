import 'package:flutter/material.dart';
import 'tambah_distribusi_screen.dart';

class DistribusiScreen extends StatelessWidget {
  const DistribusiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk riwayat distribusi
    final List<Map<String, String>> riwayatDistribusi = [
      {
        'tujuan': 'Toko Kelontong Berkah',
        'produk': 'Keripik Pisang Manis',
        'jumlah': '30 Bungkus',
        'status': 'Dikirim',
      },
      {
        'tujuan': 'Agen Plastik Jaya',
        'produk': 'Keripik Singkong Balado',
        'jumlah': '50 Bungkus',
        'status': 'Selesai',
      },
    ];

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: riwayatDistribusi.length,
        itemBuilder: (context, index) {
          final data = riwayatDistribusi[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.orange,
                child: Icon(Icons.local_shipping, color: Colors.white),
              ),
              title: Text(
                data['tujuan']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Produk: ${data['produk']} \nJumlah: ${data['jumlah']}',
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
                    : Colors.blue.shade100,
                side: BorderSide.none,
              ),
              isThreeLine: true,
            ),
          );
        },
      ),

      // Tombol Tambah Distribusi
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TambahDistribusiScreen(),
            ),
          );
        },
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
