import 'package:flutter/material.dart';

class KatalogPage extends StatelessWidget {
  const KatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Produk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        children: [
          _buildKatalogItem(Icons.grass, 'Bibit Jagung Hibrida', 'Rp 45.000', 'Panen 95 hari'),
          const Divider(height: 30, color: Colors.black12),
          _buildKatalogItem(Icons.local_florist, 'Bibit Cabai Rawit', 'Rp 30.000', 'Toleran virus kuning'),
          const Divider(height: 30, color: Colors.black12),
          _buildKatalogItem(Icons.eco, 'Pupuk Organik Cair', 'Rp 55.000', 'Ekstrak daun lamtoro'),
          const Divider(height: 30, color: Colors.black12),
          _buildKatalogItem(Icons.hardware, 'Alat Tanam Padi', 'Rp 250.000', 'Manual transplanter'),
        ],
      ),
    );
  }

  Widget _buildKatalogItem(IconData icon, String title, String price, String desc) {
    return Row(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.green.shade700, size: 28),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
              const SizedBox(height: 4),
              Text(desc, style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
            ],
          ),
        ),
        Text(price, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.green.shade700)),
      ],
    );
  }
}