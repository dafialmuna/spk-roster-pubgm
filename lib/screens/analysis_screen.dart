import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/spk_provider.dart';
import '../services/notification_service.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SpkProvider>(context, listen: false).calculate();
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Consumer<SpkProvider>(
        builder: (context, provider, _) => Text('Hasil Analisis ${provider.selectedMethod}'),
      )),
      body: Consumer<SpkProvider>(
        builder: (context, provider, child) {
          if (_isLoading) {
            return const Center(child: CircularProgressIndicator(color: Colors.amber));
          }
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: const Color(0xFF1F1F1F),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Metode SPK:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    DropdownButton<String>(
                      value: provider.selectedMethod,
                      dropdownColor: const Color(0xFF2C2C2C),
                      underline: Container(height: 2, color: Colors.amber),
                      items: const [
                        DropdownMenuItem(value: 'SAW', child: Text('SAW (Simple Additive Weighting)')),
                        DropdownMenuItem(value: 'WP', child: Text('WP (Weighted Product)')),
                      ],
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          provider.setMethod(newValue);
                        }
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: provider.ranking.isEmpty
                    ? const Center(child: Text('Tidak ada data yang bisa dianalisis.'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: provider.ranking.length,
                        itemBuilder: (context, index) {
                          final item = provider.ranking[index];
                          final alt = item['alternative'];
                          final score = item['score'] as double;
                          return Card(
                            color: index == 0 ? Colors.amber.withValues(alpha: 0.2) : const Color(0xFF2C2C2C),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(color: index == 0 ? Colors.amber : Colors.transparent, width: 2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: index == 0 ? Colors.amber : Colors.grey[800],
                                child: Text('${index + 1}', style: TextStyle(color: index == 0 ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
                              ),
                              title: Text(alt.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              trailing: Text(score.toStringAsFixed(4), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.amber)),
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    final normalized = item['normalized'] as Map<int, double>;
                                    return AlertDialog(
                                      backgroundColor: const Color(0xFF2C2C2C),
                                      title: Text('Detail Nilai: ${alt.name}', style: const TextStyle(color: Colors.amber)),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('Nilai Normalisasi per Kriteria:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                                          const SizedBox(height: 10),
                                          ...provider.criterias.map((c) {
                                            final val = normalized[c.id] ?? 0.0;
                                            return Padding(
                                              padding: const EdgeInsets.only(bottom: 8.0),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(c.name, style: const TextStyle(color: Colors.white70)),
                                                  Text(val.toStringAsFixed(4), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                                ],
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context),
                                          child: const Text('Tutup', style: TextStyle(color: Colors.amber)),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Consumer<SpkProvider>(
        builder: (context, provider, child) {
          if (provider.ranking.isEmpty) return const SizedBox.shrink();
          
          return FloatingActionButton.extended(
            onPressed: () {
              _showSaveHistoryDialog(context, provider);
            },
            backgroundColor: Colors.amber,
            foregroundColor: Colors.black,
            icon: const Icon(Icons.save_rounded),
            label: const Text('Simpan Hasil', style: TextStyle(fontWeight: FontWeight.bold)),
          );
        },
      ),
    );
  }

  void _showSaveHistoryDialog(BuildContext context, SpkProvider provider) {
    final titleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2C2C2C),
          title: const Text('Simpan ke Riwayat'),
          content: TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Nama Riwayat (opsional)',
              hintText: 'Misal: Analisis Roster Juli',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black),
              onPressed: () {
                final title = titleController.text.trim().isEmpty 
                    ? 'Analisis SPK' 
                    : titleController.text.trim();
                provider.saveHistory(title);
                Navigator.pop(context);
                
                if (provider.isNotificationsEnabled) {
                  NotificationService().showNotification(
                    title: 'Hasil Tersimpan! 🏆',
                    body: 'Riwayat "$title" berhasil ditambahkan ke database.',
                  );
                }
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Hasil analisis berhasil disimpan!'),
                    backgroundColor: Colors.green[700],
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      }
    );
  }
}
