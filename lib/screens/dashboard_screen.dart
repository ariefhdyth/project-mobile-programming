import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart'; // Import Hive

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Halo, Pemilik UMKM! 👋',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Berikut adalah ringkasan usaha Anda hari ini.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Memantau perubahan di data Produksi
          ValueListenableBuilder(
            valueListenable: Hive.box('produksiBox').listenable(),
            builder: (context, Box prodBox, _) {
              // Memantau perubahan di data Distribusi
              return ValueListenableBuilder(
                valueListenable: Hive.box('distribusiBox').listenable(),
                builder: (context, Box distBox, _) {
                  // === LOGIKA MENGHITUNG TOTAL PRODUKSI ===
                  int totalProduksi = 0;
                  for (var i = 0; i < prodBox.length; i++) {
                    final data = prodBox.getAt(i) as Map;
                    // Menghapus teks ' Pcs' agar bisa dihitung sebagai angka
                    String jmlString = data['jumlah'].toString().replaceAll(
                      ' Pcs',
                      '',
                    );
                    totalProduksi += int.tryParse(jmlString) ?? 0;
                  }

                  // === LOGIKA MENGHITUNG TOTAL DISTRIBUSI ===
                  int totalDistribusi = 0;
                  List<String> daftarMitra = []; // Untuk menghitung mitra unik

                  for (var i = 0; i < distBox.length; i++) {
                    final data = distBox.getAt(i) as Map;
                    String jmlString = data['jumlah'].toString().replaceAll(
                      ' Pcs',
                      '',
                    );
                    totalDistribusi += int.tryParse(jmlString) ?? 0;

                    // Catat nama toko tujuan jika belum ada di list
                    String? tujuan = data['tujuan'];
                    if (tujuan != null && !daftarMitra.contains(tujuan)) {
                      daftarMitra.add(tujuan);
                    }
                  }

                  // === LOGIKA MENGHITUNG SISA STOK ===
                  int sisaStok = totalProduksi - totalDistribusi;

                  // Tampilan Grid Kartu Statistik dengan data asli
                  return GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildStatCard(
                        title: 'Total Produksi',
                        value: '$totalProduksi Pcs',
                        icon: Icons.precision_manufacturing,
                        color: Colors.teal,
                      ),
                      _buildStatCard(
                        title: 'Total Distribusi',
                        value: '$totalDistribusi Pcs',
                        icon: Icons.local_shipping,
                        color: Colors.orange,
                      ),
                      _buildStatCard(
                        title: 'Sisa Stok Gudang',
                        value: '$sisaStok Pcs',
                        icon: Icons.warehouse,
                        color: Colors.purple,
                      ),
                      _buildStatCard(
                        title: 'Mitra Aktif',
                        value: '${daftarMitra.length} Toko',
                        icon: Icons.store,
                        color: Colors.blue,
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  // Helper Method untuk membuat Kartu Statistik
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
