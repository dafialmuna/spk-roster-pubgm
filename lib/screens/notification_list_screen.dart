import 'package:flutter/material.dart';

class NotificationListScreen extends StatelessWidget {
  const NotificationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data notifikasi (Bisa digabung dengan data dari Firebase nantinya)
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Selamat Datang di SPK Roster PUBGM!',
        'message': 'Aplikasi Sistem Pendukung Keputusan pemilihan roster sudah siap digunakan. Mulai dengan mengatur Kriteria.',
        'time': 'Baru saja',
        'icon': Icons.rocket_launch_rounded,
        'color': Colors.blue,
        'isRead': false,
      },
      {
        'title': 'Pembaruan Firebase Berhasil',
        'message': 'Sistem Cloud Messaging telah terhubung dengan server aplikasi Anda.',
        'time': '2 jam yang lalu',
        'icon': Icons.cloud_done_rounded,
        'color': Colors.green,
        'isRead': true,
      },
      {
        'title': 'Tips: Analisis SAW & WP',
        'message': 'Gunakan metode SAW untuk perbandingan linier, dan WP untuk pembobotan perkalian.',
        'time': '1 hari yang lalu',
        'icon': Icons.tips_and_updates_rounded,
        'color': Colors.amber,
        'isRead': true,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Kotak Masuk Notifikasi', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
      ),
      body: notifications.isEmpty 
        ? const Center(
            child: Text(
              'Belum ada notifikasi terbaru.',
              style: TextStyle(color: Colors.white54, fontSize: 16),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notif = notifications[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: notif['isRead'] ? const Color(0xFF1F1F1F) : const Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: notif['isRead'] ? Colors.white10 : Colors.amber.withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: notif['color'].withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(notif['icon'], color: notif['color'], size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  notif['title'],
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: notif['isRead'] ? FontWeight.normal : FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (!notif['isRead'])
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.amber,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            notif['message'],
                            style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            notif['time'],
                            style: const TextStyle(color: Colors.white38, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
    );
  }
}
