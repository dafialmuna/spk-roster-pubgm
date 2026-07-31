import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/spk_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Riwayat SPK', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<SpkProvider>(
        builder: (context, provider, child) {
          if (provider.historyList.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history_rounded, size: 80, color: Colors.white24),
                  SizedBox(height: 16),
                  Text(
                    'Belum ada riwayat',
                    style: TextStyle(color: Colors.white54, fontSize: 18),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.historyList.length,
            itemBuilder: (context, index) {
              final item = provider.historyList[index];
              final dateStr = item['date'] as String;
              final parsedDate = DateTime.parse(dateStr);
              final formattedDate = '${parsedDate.day}/${parsedDate.month}/${parsedDate.year} ${parsedDate.hour}:${parsedDate.minute.toString().padLeft(2, '0')}';
              
              final topResults = item['top_results'] as List;

              return Card(
                color: const Color(0xFF1F1F1F),
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.white10),
                ),
                child: ExpansionTile(
                  iconColor: Colors.amber,
                  collapsedIconColor: Colors.white54,
                  title: Text(
                    item['title'] ?? 'Analisis SPK',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Text(
                    '$formattedDate • Metode: ${item['method']}',
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Top 3 Peringkat:',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
                          ),
                          const SizedBox(height: 10),
                          ...topResults.asMap().entries.map((entry) {
                            int rank = entry.key + 1;
                            var result = entry.value;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '$rank. ${result['name']}',
                                    style: TextStyle(
                                      color: rank == 1 ? Colors.white : Colors.white70,
                                      fontWeight: rank == 1 ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                  Text(
                                    (result['score'] as double).toStringAsFixed(4),
                                    style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            );
                          }),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton.icon(
                              onPressed: () {
                                provider.removeHistory(item['id']);
                              },
                              icon: const Icon(Icons.delete, color: Colors.redAccent, size: 18),
                              label: const Text('Hapus Riwayat', style: TextStyle(color: Colors.redAccent)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
