import 'package:flutter/material.dart';

class KontakPage extends StatelessWidget {
  const KontakPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pusat Bantuan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Ada pertanyaan tentang bibit atau pesanan?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 8),
          Text('Tim ahli agronomi kami siap membantu Anda.', style: TextStyle(fontSize: 15, color: Colors.grey.shade600)),
          const SizedBox(height: 40),

          _buildContactRow(Icons.phone_outlined, 'Telepon', '+62 85647137314 - Sutani'),
          const SizedBox(height: 24),
          _buildContactRow(Icons.email_outlined, 'Email', 'flownfarm.id.com'),
          const SizedBox(height: 24),
          _buildContactRow(Icons.location_on_outlined, 'Kantor', 'Jl. Agraria No. 42, Yogyakarta'),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.green.shade700, size: 24),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
          ],
        )
      ],
    );
  }
}