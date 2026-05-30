import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'tambah_produksi_screen.dart';

class ProduksiScreen extends StatelessWidget {
  const ProduksiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: Hive.box('produksiBox').listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada data produksi.\nKlik tombol + untuk menambah data.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: box.length,
            itemBuilder: (context, index) {
              final itemKey = box.keyAt(index);
              final data = box.getAt(index) as Map;

              return Dismissible(
                key: Key(itemKey.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20.0),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                onDismissed: (direction) {
                  // Hapus data dari database Hive
                  box.deleteAt(index);

                  // Notifikasi sukses hapus
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${data['produk']} berhasil dihapus'),
                      backgroundColor: Colors.red.shade400,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                child: Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    //  Menambahkan OnTap untuk masuk ke halaman edit dengan mengirim data yang mau diedit
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TambahProduksiScreen(
                            index: index, // Mengirim index data yang mau diedit
                            initialData: data, // Mengirim data lamanya
                          ),
                        ),
                      );
                    },
                    leading: const CircleAvatar(
                      backgroundColor: Colors.teal,
                      child: Icon(Icons.inventory_2, color: Colors.white),
                    ),
                    title: Text(
                      data['produk'] ?? 'Produk Tidak Diketahui',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Jumlah: ${data['jumlah']} \nTanggal: ${data['tanggal']}',
                    ),
                    trailing: Chip(
                      label: Text(
                        data['status'] ?? '-',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      backgroundColor: Colors.green.shade100,
                      side: BorderSide.none,
                    ),
                    isThreeLine: true,
                  ),
                ),
              );
            },
          );
        },
      ),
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
