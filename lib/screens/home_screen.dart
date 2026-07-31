import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/spk_provider.dart';
import 'criteria_screen.dart';
import 'alternative_screen.dart';
import 'analysis_screen.dart';
import 'profile_screen.dart';
import 'notification_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('SPK Roster PUBGM', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active_outlined, color: Colors.amber),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationListScreen()));
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              // Profile Section (Static, no navigation)
              Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2C2C2C), Color(0xFF1A1A1A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withOpacity(0.15),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                    border: Border.all(color: Colors.amber.withOpacity(0.3), width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.amber, width: 2.5),
                        ),
                        child: Consumer<SpkProvider>(
                          builder: (context, provider, child) {
                            return CircleAvatar(
                              radius: 35,
                              backgroundImage: NetworkImage(provider.profileImageUrl),
                              backgroundColor: Colors.grey,
                            );
                          }
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Consumer<SpkProvider>(
                          builder: (context, provider, child) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  provider.profileName,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.amber.withOpacity(0.5)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.verified, color: Colors.amber, size: 14),
                                      const SizedBox(width: 6),
                                      Text(
                                        provider.profileRole,
                                        style: const TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 35),
              
              // Menu Section
              const Text(
                'Menu Utama',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 15),
              
              _buildMenuCard(
                context, 
                'Input Kriteria', 
                'Atur bobot dan kriteria penilaian',
                Icons.list_alt_rounded, 
                const Color(0xFF3949AB),
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CriteriaScreen()))
              ),
              const SizedBox(height: 16),
              _buildMenuCard(
                context, 
                'Input Alternatif', 
                'Masukkan data calon roster & nilai',
                Icons.people_alt_rounded, 
                const Color(0xFF00897B),
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AlternativeScreen()))
              ),
              const SizedBox(height: 16),
              _buildMenuCard(
                context, 
                'Analisis SPK', 
                'Proses perhitungan SAW & Hasil',
                Icons.analytics_rounded, 
                const Color(0xFFE53935),
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AnalysisScreen()))
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, String subtitle, IconData icon, Color iconColor, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1F1F1F),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ]
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: iconColor.withOpacity(0.3)),
              ),
              child: Icon(icon, size: 32, color: iconColor),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.white54, height: 1.3),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white30, size: 18),
          ],
        ),
      ),
    );
  }
}
