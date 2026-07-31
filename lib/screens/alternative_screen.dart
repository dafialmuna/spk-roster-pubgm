import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/spk_provider.dart';
import '../models/alternative.dart';
import '../models/assessment.dart';

class AlternativeScreen extends StatelessWidget {
  const AlternativeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alternatif & Penilaian')),
      body: Consumer<SpkProvider>(
        builder: (context, provider, child) {
          if (provider.alternatives.isEmpty) {
            return const Center(child: Text('Belum ada alternatif pemain.'));
          }
          return ListView.builder(
            itemCount: provider.alternatives.length,
            itemBuilder: (context, index) {
              final alt = provider.alternatives[index];
              return Card(
                color: const Color(0xFF2C2C2C),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ExpansionTile(
                  title: Text(alt.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.amber)),
                  children: provider.criterias.map((crit) {
                    final assessmentsList = provider.assessments.where((a) => a.alternativeId == alt.id && a.criteriaId == crit.id);
                    final assess = assessmentsList.isNotEmpty ? assessmentsList.first : null;
                    final value = assess != null ? assess.value.toString() : '0.0';
                    return ListTile(
                      title: Text(crit.name),
                      trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: Consumer<SpkProvider>(
        builder: (context, provider, child) {
          return FloatingActionButton(
            backgroundColor: Colors.amber,
            foregroundColor: Colors.black,
            child: const Icon(Icons.add),
            onPressed: () => _showAddAlternativeDialog(context, provider),
          );
        },
      ),
    );
  }

  void _showAddAlternativeDialog(BuildContext context, SpkProvider provider) {
    final nameController = TextEditingController();
    // Controllers for each criteria's assessment value
    final Map<int, TextEditingController> assessmentControllers = {};
    for (var crit in provider.criterias) {
      assessmentControllers[crit.id!] = TextEditingController();
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2C2C2C),
          title: const Text('Tambah Alternatif & Nilai'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Nama Pemain / Alternatif', labelStyle: TextStyle(color: Colors.amber)),
                ),
                const SizedBox(height: 20),
                const Text('Masukkan Nilai Kriteria:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ...provider.criterias.map((crit) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: TextField(
                      controller: assessmentControllers[crit.id],
                      decoration: InputDecoration(
                        labelText: '${crit.name} (${crit.type})',
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  );
                }).toList(),
              ],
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
                if (nameController.text.isNotEmpty) {
                  // Add alternative
                  final newAltId = provider.alternatives.isNotEmpty 
                      ? provider.alternatives.map((a) => a.id!).reduce((a, b) => a > b ? a : b) + 1 
                      : 1;
                  
                  final newAlternative = Alternative(id: newAltId, name: nameController.text);
                  
                  // Add assessments
                  final List<Assessment> newAssessments = [];
                  for (var crit in provider.criterias) {
                    final valText = assessmentControllers[crit.id]?.text ?? '0';
                    final value = double.tryParse(valText) ?? 0.0;
                    newAssessments.add(Assessment(
                      alternativeId: newAltId,
                      criteriaId: crit.id!,
                      value: value,
                    ));
                  }

                  provider.addAlternativeWithAssessments(newAlternative, newAssessments);
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }
}
