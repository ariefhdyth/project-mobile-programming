import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/dashboard_screen.dart';
import 'screens/produksi_screen.dart';
import 'screens/distribusi_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Pastikan binding sudah siap sebelum inisialisasi Hive
  await Hive.initFlutter(); // Inisialisasi Hive untuk Flutter

  // Membuka Box (Tabel) sebelum aplikasi berjalan
  await Hive.openBox('produksiBox');
  await Hive.openBox('distribusiBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pencatatan UMKM',
      debugShowCheckedModeBanner: false, // Menghilangkan pita debug di pojok
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal), // Tema warna
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Index untuk melacak menu mana yang sedang aktif
  int _selectedIndex = 0;

  // Daftar halaman sekarang memanggil class dari file terpisah
  final List<Widget> _pages = const [
    DashboardScreen(),
    ProduksiScreen(),
    DistribusiScreen(),
  ];

  // Fungsi saat menu bawah diklik
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'UMKM Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _pages[_selectedIndex], // Menampilkan halaman sesuai index
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.precision_manufacturing),
            label: 'Produksi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: 'Distribusi',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        onTap: _onItemTapped,
      ),
    );
  }
}
