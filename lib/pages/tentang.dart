import 'package:flutter/material.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Kami', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Misi Kami Adalah', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.green.shade600, letterSpacing: 1)),
            const SizedBox(height: 12),
            const Text(
              'Mendukung ketahanan pangan lokal melalui distribusi bibit unggul dan teknologi pertanian presisi.',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.black87, height: 1.4),
            ),
            const SizedBox(height: 40),
            
            Row(
              children: [
                Expanded(child: _buildInfoCard('10K+', 'Petani Mitra')),
                const SizedBox(width: 16),
                Expanded(child: _buildInfoCard('50+', 'Jenis Bibit')),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}