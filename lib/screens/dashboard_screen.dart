import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ucapan Selamat Datang
          const Text(
            'Halo, Pemilik UMKM! 👋',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Berikut adalah ringkasan usaha Anda hari ini.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Grid untuk Kartu Statistik
          GridView.count(
            crossAxisCount: 2, // Membagi menjadi 2 kolom
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            shrinkWrap:
                true, // Agar GridView bisa bersanding dengan Widget lain di dalam ScrollView
            physics:
                const NeverScrollableScrollPhysics(), // Scroll utama ditangani oleh SingleChildScrollView
            children: [
              // Kartu 1: Total Produksi
              _buildStatCard(
                title: 'Total Produksi',
                value: '150 Pcs',
                icon: Icons.precision_manufacturing,
                color: Colors.teal,
              ),
              // Kartu 2: Total Distribusi
              _buildStatCard(
                title: 'Total Distribusi',
                value: '80 Pcs',
                icon: Icons.local_shipping,
                color: Colors.orange,
              ),
              // Kartu 3: Sisa Stok
              _buildStatCard(
                title: 'Sisa Stok Gudang',
                value: '70 Pcs',
                icon: Icons.warehouse,
                color: Colors.purple,
              ),
              // Kartu 4: Total Mitra/Toko
              _buildStatCard(
                title: 'Mitra Aktif',
                value: '2 Toko',
                icon: Icons.store,
                color: Colors.blue,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper Method untuk membuat Kartu Statistik agar tidak menulis kode berulang
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color),
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.normal,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
