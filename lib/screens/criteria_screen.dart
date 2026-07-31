import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/spk_provider.dart';
import '../models/criteria.dart';
import '../database/database_helper.dart';

class CriteriaScreen extends StatelessWidget {
  const CriteriaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Kriteria')),
      body: Consumer<SpkProvider>(
        builder: (context, provider, child) {
          if (provider.criterias.isEmpty) {
            return const Center(child: Text('Belum ada kriteria.'));
          }
          return ListView.builder(
            itemCount: provider.criterias.length,
            itemBuilder: (context, index) {
              final criteria = provider.criterias[index];
              return Card(
                color: const Color(0xFF2C2C2C),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(criteria.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Tipe: ${criteria.type} | Bobot: ${criteria.weight}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      provider.removeCriteria(criteria.id!);
                    },
                  ),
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
            onPressed: () => _showAddCriteriaDialog(context, provider),
          );
        },
      ),
    );
  }

  void _showAddCriteriaDialog(BuildContext context, SpkProvider provider) {
    final nameController = TextEditingController();
    final weightController = TextEditingController();
    String selectedType = 'Benefit';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF2C2C2C),
              title: const Text('Tambah Kriteria'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Nama Kriteria'),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: const InputDecoration(labelText: 'Tipe'),
                    items: ['Benefit', 'Cost'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedType = newValue!;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: weightController,
                    decoration: const InputDecoration(labelText: 'Bobot (Misal: 0.1)'),
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal', style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black),
                  onPressed: () {
                    final weight = double.tryParse(weightController.text) ?? 0.0;
                    if (nameController.text.isNotEmpty && weight > 0) {
                      final newId = provider.criterias.isNotEmpty 
                          ? provider.criterias.map((c) => c.id!).reduce((a, b) => a > b ? a : b) + 1 
                          : 1;
                      
                      provider.addCriteria(Criteria(
                        id: newId,
                        name: nameController.text,
                        type: selectedType,
                        weight: weight,
                      ));
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          }
        );
      },
    );
  }
}
