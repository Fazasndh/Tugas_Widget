import 'package:flutter/material.dart';
import 'pages/tentang.dart';
import 'pages/katalog.dart';
import 'pages/kontak.dart';

void main() {
  runApp(const FlownFarmApp());
}

class FlownFarmApp extends StatelessWidget {
  const FlownFarmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FlownFarm',
      theme: ThemeData(
        // Tema Bersih (Clean UI)
        scaffoldBackgroundColor: Colors.white,
        primarySwatch: Colors.green,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0, 
          centerTitle: true,
        ),
      ),
      home: const BerandaPage(),
    );
  }
}

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri untuk kesan modern
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.agriculture, size: 40, color: Colors.green.shade700),
              ),
              const SizedBox(height: 24),
              
              const Text('FlownFarm.', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.black87, letterSpacing: -1)),
              const SizedBox(height: 8),
              Text('Katalog bibit & alat tani modern.\nTumbuh bersama petani lokal.', style: TextStyle(color: Colors.grey.shade600, fontSize: 16, height: 1.5)),
              const SizedBox(height: 40),

              // Menu Navigasi Modern (Flat Design)
              _buildCleanMenu(context, 'Katalog Produk', 'Lihat bibit & alat tani', Icons.inventory_2_outlined, const KatalogPage()),
              const SizedBox(height: 16),
              _buildCleanMenu(context, 'Tentang Kami', 'Visi & Misi FlownFarm', Icons.eco_outlined, const TentangPage()),
              const SizedBox(height: 16),
              _buildCleanMenu(context, 'Pusat Bantuan', 'Hubungi tim ahli kami', Icons.support_agent_outlined, const KontakPage()),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Menu Bersih tanpa bayangan tebal
  Widget _buildCleanMenu(BuildContext context, String title, String subtitle, IconData icon, Widget page) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.green.shade600, size: 28),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}