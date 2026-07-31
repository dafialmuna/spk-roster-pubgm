import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Bantuan & Dukungan', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          const Icon(Icons.help_center_rounded, size: 80, color: Colors.amber),
          const SizedBox(height: 20),
          const Text(
            'Tentang Aplikasi',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            'Aplikasi Sistem Pendukung Keputusan (SPK) ini dibuat untuk membantu tim Esports dalam menentukan roster PUBG Mobile terbaik menggunakan metode Simple Additive Weighting (SAW) dan Weighted Product (WP).',
            style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          _buildFaqItem('Bagaimana cara menghitung?', 'Masukkan kriteria dan alternatif (pemain), lalu buka menu Analisis SPK. Pilih metode di dropdown atas, dan aplikasi akan mengurutkan pemain terbaik otomatis.'),
          const SizedBox(height: 16),
          _buildFaqItem('Apa beda Cost dan Benefit?', 'Benefit untuk kriteria yang semakin besar semakin baik (misal K/D Ratio). Cost untuk kriteria yang semakin kecil semakin baik (misal Gaji/Harga Transfer).'),
          const SizedBox(height: 40),
          const Text(
            'Butuh Bantuan Lebih Lanjut?',
            style: TextStyle(color: Colors.amber, fontSize: 16, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            'Hubungi Pengembang:\ndafi.almunawar@student.ac.id',
            style: TextStyle(color: Colors.white54, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: ExpansionTile(
        iconColor: Colors.amber,
        collapsedIconColor: Colors.white54,
        title: Text(question, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(answer, style: const TextStyle(color: Colors.white70, height: 1.5)),
          ),
        ],
      ),
    );
  }
}
