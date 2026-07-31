import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/spk_provider.dart';
import '../services/notification_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Pengaturan', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<SpkProvider>(
        builder: (context, provider, child) {
          return ListView(
            padding: const EdgeInsets.all(20.0),
            children: [
              const Text('Aplikasi', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              _buildSettingItem(
                icon: Icons.notifications_active_outlined,
                title: 'Notifikasi',
                subtitle: 'Aktifkan pemberitahuan saat analisis disimpan',
                trailing: Switch(
                  value: provider.isNotificationsEnabled,
                  activeColor: Colors.amber,
                  onChanged: (val) async {
                    if (val) {
                      bool granted = await NotificationService().requestPermission();
                      if (!granted) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Izin notifikasi ditolak oleh sistem')),
                          );
                        }
                        return; // Don't toggle if denied
                      }
                    }
                    provider.toggleNotifications(val);
                  },
                ),
              ),
              const SizedBox(height: 30),
              const Text('Data & Penyimpanan', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
          _buildSettingItem(
            icon: Icons.history_rounded,
            title: 'Hapus Semua Riwayat',
            subtitle: 'Hapus riwayat analisis dari memori',
            textColor: Colors.redAccent,
            onTap: () {
              _showConfirmDialog(
                context, 
                title: 'Hapus Riwayat?', 
                content: 'Apakah Anda yakin ingin menghapus semua riwayat analisis?',
                onConfirm: () {
                  final provider = Provider.of<SpkProvider>(context, listen: false);
                  // Menghapus satu per satu dari belakang agar aman
                  final ids = provider.historyList.map((h) => h['id'] as String).toList();
                  for (var id in ids) {
                    provider.removeHistory(id);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Semua riwayat berhasil dihapus')));
                }
              );
            },
          ),
        ],
      );
    }),
  );
}

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    Color textColor = Colors.white,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white70),
      ),
      title: Text(title, style: TextStyle(color: textColor, fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      trailing: trailing,
      onTap: onTap,
    );
  }

  void _showConfirmDialog(BuildContext context, {required String title, required String content, required VoidCallback onConfirm}) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF2C2C2C),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(content, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pop(ctx);
              onConfirm();
            },
            child: const Text('Hapus'),
          ),
        ],
      )
    );
  }
}
