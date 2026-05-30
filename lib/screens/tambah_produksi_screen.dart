import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart'; // Untuk memformat tanggal

class TambahProduksiScreen extends StatefulWidget {
  final int? index; // Jika null = Tambah, jika ada isinya = Edit
  final Map? initialData;

  const TambahProduksiScreen({super.key, this.index, this.initialData});

  @override
  State<TambahProduksiScreen> createState() => _TambahProduksiScreenState();
}

class _TambahProduksiScreenState extends State<TambahProduksiScreen> {
  final _namaProdukController = TextEditingController();
  final _jumlahController = TextEditingController();
  final _tanggalController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Jika dalam mode EDIT, isi field dengan data lama
    if (widget.initialData != null) {
      _namaProdukController.text = widget.initialData!['produk'] ?? '';
      // Mengambil angkanya saja (menghapus teks ' Pcs')
      _jumlahController.text = widget.initialData!['jumlah']
          .toString()
          .replaceAll(' Pcs', '');
      _tanggalController.text = widget.initialData!['tanggal'] ?? '';
    } else {
      // Jika mode TAMBAH, default tanggal diisi hari ini
      _tanggalController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }
  }

  // Fungsi untuk memunculkan kalender pop-up (Date Picker)
  Future<void> _pilihTanggal() async {
    DateTime? tanggalTerpilih = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020), // Batas tahun ke belakang
      lastDate: DateTime(2030), // Batas tahun ke depan
    );

    if (tanggalTerpilih != null) {
      setState(() {
        // Format tanggal menjadi DD/MM/YYYY
        _tanggalController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(tanggalTerpilih);
      });
    }
  }

  @override
  void dispose() {
    _namaProdukController.dispose();
    _jumlahController.dispose();
    _tanggalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Cek apakah ini mode edit atau tambah untuk menentukan judul halaman
    bool isEdit = widget.index != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Catatan Produksi' : 'Catatan Produksi Baru'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isEdit ? 'Ubah Detail Produksi' : 'Isi Detail Produksi',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Produksi (Pcs)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.production_quantity_limits),
              ),
            ),
            const SizedBox(height: 16),

            // Input Tanggal (Sekarang memakai Date Picker)
            TextField(
              controller: _tanggalController,
              readOnly: true, // Membuat textfield tidak bisa diketik manual
              onTap: _pilihTanggal, // Memanggil kalender saat diklik
              decoration: const InputDecoration(
                labelText: 'Tanggal Produksi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
                suffixIcon: Icon(
                  Icons.arrow_drop_down,
                ), // Indikator bahwa ini bisa diklik bawah
              ),
            ),
            const SizedBox(height: 32),

            // Tombol Simpan / Update
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  String nama = _namaProdukController.text;
                  String jumlah = _jumlahController.text;
                  String tanggal = _tanggalController.text;

                  if (nama.isEmpty || jumlah.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Nama dan Jumlah harus diisi!'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  final box = Hive.box('produksiBox');
                  final dataProduksi = {
                    'produk': nama,
                    'jumlah': '$jumlah Pcs',
                    'tanggal': tanggal,
                    'status': 'Selesai',
                  };

                  if (isEdit) {
                    // JIKA MODE EDIT: Gunakan putAt untuk menimpa data lama berdasarkan indexnya
                    box.putAt(widget.index!, dataProduksi);
                  } else {
                    // JIKA MODE TAMBAH: Gunakan add seperti biasa
                    box.add(dataProduksi);
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isEdit
                            ? 'Berhasil memperbarui data'
                            : 'Berhasil menyimpan data',
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );

                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  isEdit ? 'Simpan Perubahan' : 'Simpan Catatan',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
