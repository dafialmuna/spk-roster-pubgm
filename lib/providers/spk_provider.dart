import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import '../database/database_helper.dart';
import '../models/criteria.dart';
import '../models/alternative.dart';
import '../models/assessment.dart';

class SpkProvider with ChangeNotifier {
  List<Criteria> criterias = [];
  List<Alternative> alternatives = [];
  List<Assessment> assessments = [];
  
  // Results & History
  List<Map<String, dynamic>> ranking = [];
  String selectedMethod = 'SAW'; // Default method
  List<Map<String, dynamic>> historyList = [];

  // Profile Data
  String profileName = 'Coach PUBGM';
  String profileRole = 'Esports Manager';
  String profileImageUrl = 'https://i.pravatar.cc/150?img=11';

  // Settings Data
  bool isNotificationsEnabled = true;

  SpkProvider() {
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final dbVersion = prefs.getInt('db_version') ?? 1;
    
    profileName = prefs.getString('profileName') ?? 'Coach PUBGM';
    profileRole = prefs.getString('profileRole') ?? 'Esports Manager';
    profileImageUrl = prefs.getString('profileImageUrl') ?? 'https://i.pravatar.cc/150?img=11';
    isNotificationsEnabled = prefs.getBool('isNotificationsEnabled') ?? true;

    String? criteriaStr = prefs.getString('criterias');
    String? altStr = prefs.getString('alternatives');
    String? assessStr = prefs.getString('assessments');
    String? historyStr = prefs.getString('historyList');

    if (dbVersion < 3) {
      criteriaStr = null;
      altStr = null;
      assessStr = null;
      historyStr = null;
      await prefs.setInt('db_version', 3);
    }

    if (criteriaStr != null && altStr != null && assessStr != null) {
      criterias = (json.decode(criteriaStr) as List).map((i) => Criteria.fromMap(i)).toList();
      alternatives = (json.decode(altStr) as List).map((i) => Alternative.fromMap(i)).toList();
      assessments = (json.decode(assessStr) as List).map((i) => Assessment.fromMap(i)).toList();
      if (historyStr != null) {
        historyList = List<Map<String, dynamic>>.from(json.decode(historyStr));
      }
      calculate();
      return;
    }

    // Seed Data
    criterias = [
      Criteria(id: 1, name: 'K/D Ratio', type: 'Benefit', weight: 0.30),
      Criteria(id: 2, name: 'Win Rate (%)', type: 'Benefit', weight: 0.20),
      Criteria(id: 3, name: 'Pengalaman Turnamen (Tahun)', type: 'Benefit', weight: 0.15),
      Criteria(id: 4, name: 'Usia (Tahun)', type: 'Cost', weight: 0.15),
      Criteria(id: 5, name: 'Gaji / Harga Transfer (Juta)', type: 'Cost', weight: 0.20),
    ];

    alternatives = [
      Alternative(id: 1, name: 'Zuxxy'),
      Alternative(id: 2, name: 'Luxxy'),
      Alternative(id: 3, name: 'Ryzen'),
      Alternative(id: 4, name: 'Microboy'),
      Alternative(id: 5, name: 'Uhigh'),
      Alternative(id: 6, name: 'GenFos'),
      Alternative(id: 7, name: 'Liquid'),
      Alternative(id: 8, name: 'Boyka'),
      Alternative(id: 9, name: 'Satar'),
      Alternative(id: 10, name: 'Lapar'),
    ];

    assessments = [
      Assessment(alternativeId: 1, criteriaId: 1, value: 1.5), Assessment(alternativeId: 1, criteriaId: 2, value: 15.0), Assessment(alternativeId: 1, criteriaId: 3, value: 5.0), Assessment(alternativeId: 1, criteriaId: 4, value: 20.0), Assessment(alternativeId: 1, criteriaId: 5, value: 200.0),
      Assessment(alternativeId: 2, criteriaId: 1, value: 1.4), Assessment(alternativeId: 2, criteriaId: 2, value: 14.0), Assessment(alternativeId: 2, criteriaId: 3, value: 5.0), Assessment(alternativeId: 2, criteriaId: 4, value: 20.0), Assessment(alternativeId: 2, criteriaId: 5, value: 190.0),
      Assessment(alternativeId: 3, criteriaId: 1, value: 1.8), Assessment(alternativeId: 3, criteriaId: 2, value: 12.0), Assessment(alternativeId: 3, criteriaId: 3, value: 4.0), Assessment(alternativeId: 3, criteriaId: 4, value: 21.0), Assessment(alternativeId: 3, criteriaId: 5, value: 250.0),
      Assessment(alternativeId: 4, criteriaId: 1, value: 1.2), Assessment(alternativeId: 4, criteriaId: 2, value: 16.0), Assessment(alternativeId: 4, criteriaId: 3, value: 5.0), Assessment(alternativeId: 4, criteriaId: 4, value: 22.0), Assessment(alternativeId: 4, criteriaId: 5, value: 150.0),
      Assessment(alternativeId: 5, criteriaId: 1, value: 1.6), Assessment(alternativeId: 5, criteriaId: 2, value: 10.0), Assessment(alternativeId: 5, criteriaId: 3, value: 3.0), Assessment(alternativeId: 5, criteriaId: 4, value: 19.0), Assessment(alternativeId: 5, criteriaId: 5, value: 180.0),
      Assessment(alternativeId: 6, criteriaId: 1, value: 1.3), Assessment(alternativeId: 6, criteriaId: 2, value: 13.0), Assessment(alternativeId: 6, criteriaId: 3, value: 2.0), Assessment(alternativeId: 6, criteriaId: 4, value: 19.0), Assessment(alternativeId: 6, criteriaId: 5, value: 100.0),
      Assessment(alternativeId: 7, criteriaId: 1, value: 1.4), Assessment(alternativeId: 7, criteriaId: 2, value: 12.0), Assessment(alternativeId: 7, criteriaId: 3, value: 3.0), Assessment(alternativeId: 7, criteriaId: 4, value: 19.0), Assessment(alternativeId: 7, criteriaId: 5, value: 120.0),
      Assessment(alternativeId: 8, criteriaId: 1, value: 1.1), Assessment(alternativeId: 8, criteriaId: 2, value: 8.0), Assessment(alternativeId: 8, criteriaId: 3, value: 2.0), Assessment(alternativeId: 8, criteriaId: 4, value: 18.0), Assessment(alternativeId: 8, criteriaId: 5, value: 80.0),
      Assessment(alternativeId: 9, criteriaId: 1, value: 1.5), Assessment(alternativeId: 9, criteriaId: 2, value: 14.0), Assessment(alternativeId: 9, criteriaId: 3, value: 4.0), Assessment(alternativeId: 9, criteriaId: 4, value: 21.0), Assessment(alternativeId: 9, criteriaId: 5, value: 170.0),
      Assessment(alternativeId: 10, criteriaId: 1, value: 1.7), Assessment(alternativeId: 10, criteriaId: 2, value: 11.0), Assessment(alternativeId: 10, criteriaId: 3, value: 2.0), Assessment(alternativeId: 10, criteriaId: 4, value: 19.0), Assessment(alternativeId: 10, criteriaId: 5, value: 140.0),
    ];

    _saveData();
    calculate();
  }

  void setMethod(String method) {
    selectedMethod = method;
    calculate();
  }

  void calculate() {
    if (selectedMethod == 'SAW') {
      _calculateSAW();
    } else {
      _calculateWP();
    }
  }


  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('criterias', json.encode(criterias.map((c) => c.toMap()).toList()));
    await prefs.setString('alternatives', json.encode(alternatives.map((a) => a.toMap()).toList()));
    await prefs.setString('assessments', json.encode(assessments.map((a) => a.toMap()).toList()));
    await prefs.setString('historyList', json.encode(historyList));
  }

  void saveHistory(String title) {
    if (ranking.isEmpty) return;

    final historyItem = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': title,
      'date': DateTime.now().toIso8601String(),
      'method': selectedMethod,
      'top_results': ranking.take(3).map((r) {
        return {
          'name': (r['alternative'] as Alternative).name,
          'score': r['score'] as double,
        };
      }).toList(),
    };

    // Add to top of list
    historyList.insert(0, historyItem);
    _saveData();
    notifyListeners();
  }

  void removeHistory(String id) {
    historyList.removeWhere((h) => h['id'] == id);
    _saveData();
    notifyListeners();
  }

  void addCriteria(Criteria criteria) {
    criterias.add(criteria);
    _saveData();
    notifyListeners();
  }

  void removeCriteria(int id) {
    criterias.removeWhere((c) => c.id == id);
    _saveData();
    notifyListeners();
  }

  Future<void> updateProfile(String name, String role, String imageUrl) async {
    profileName = name;
    profileRole = role;
    profileImageUrl = imageUrl;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profileName', name);
    await prefs.setString('profileRole', role);
    await prefs.setString('profileImageUrl', imageUrl);
  }

  Future<void> toggleNotifications(bool value) async {
    isNotificationsEnabled = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isNotificationsEnabled', value);
  }

  void addAlternativeWithAssessments(Alternative alt, List<Assessment> newAssessments) {
    alternatives.add(alt);
    assessments.addAll(newAssessments);
    _saveData();
    notifyListeners();
  }

  void _calculateSAW() {
    if (criterias.isEmpty || alternatives.isEmpty || assessments.isEmpty) {
      ranking = [];
      notifyListeners();
      return;
    }

    // 1. Find Max/Min for each criteria
    Map<int, double> minValues = {};
    Map<int, double> maxValues = {};

    for (var criteria in criterias) {
      double min = double.maxFinite;
      double max = -double.maxFinite;

      var criteriaAssessments = assessments.where((a) => a.criteriaId == criteria.id).toList();
      
      for (var a in criteriaAssessments) {
        if (a.value < min) min = a.value;
        if (a.value > max) max = a.value;
      }

      minValues[criteria.id!] = min;
      maxValues[criteria.id!] = max;
    }

    // 2. Normalize and calculate final score
    List<Map<String, dynamic>> results = [];

    for (var alt in alternatives) {
      double totalScore = 0.0;
      Map<int, double> normalizedValues = {};

      var altAssessments = assessments.where((a) => a.alternativeId == alt.id).toList();

      for (var criteria in criterias) {
        // Find assessment for this criteria
        var assessment = altAssessments.firstWhere(
          (a) => a.criteriaId == criteria.id, 
          orElse: () => Assessment(alternativeId: alt.id!, criteriaId: criteria.id!, value: 0)
        );

        double normalized = 0.0;
        if (criteria.type == 'Benefit') {
          normalized = maxValues[criteria.id]! == 0 ? 0 : assessment.value / maxValues[criteria.id]!;
        } else { // Cost
          normalized = assessment.value == 0 ? 0 : minValues[criteria.id]! / assessment.value;
        }
        
        normalizedValues[criteria.id!] = normalized;
        totalScore += normalized * criteria.weight;
      }

      results.add({
        'alternative': alt,
        'score': totalScore,
        'normalized': normalizedValues,
      });
    }

    // 3. Sort descending by score
    results.sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));
    
    ranking = results;
    notifyListeners();
  }

  void _calculateWP() {
    if (criterias.isEmpty || alternatives.isEmpty || assessments.isEmpty) {
      ranking = [];
      notifyListeners();
      return;
    }

    // 1. Normalize Weights (so sum = 1)
    double totalWeight = criterias.fold(0.0, (sum, c) => sum + c.weight);
    Map<int, double> normalizedWeights = {};
    for (var c in criterias) {
      double w = c.weight / totalWeight;
      // In WP, Cost criteria gets negative weight
      if (c.type == 'Cost') {
        w = -w;
      }
      normalizedWeights[c.id!] = w;
    }

    // 2. Calculate Vector S for each alternative
    List<Map<String, dynamic>> sVectors = [];
    double sumOfVectorS = 0.0;

    for (var alt in alternatives) {
      double vectorS = 1.0;
      var altAssessments = assessments.where((a) => a.alternativeId == alt.id).toList();
      Map<int, double> details = {};

      for (var criteria in criterias) {
        var assessment = altAssessments.firstWhere(
          (a) => a.criteriaId == criteria.id, 
          orElse: () => Assessment(alternativeId: alt.id!, criteriaId: criteria.id!, value: 1) // default to 1 to avoid multiply by 0
        );
        
        double value = assessment.value == 0 ? 1 : assessment.value; // Avoid 0^w
        double w = normalizedWeights[criteria.id]!;
        
        double power = pow(value, w).toDouble();
        vectorS *= power;
        details[criteria.id!] = power;
      }

      sVectors.add({
        'alternative': alt,
        'vectorS': vectorS,
        'details': details,
      });
      sumOfVectorS += vectorS;
    }

    // 3. Calculate Vector V (Final Score)
    List<Map<String, dynamic>> results = [];
    for (var sv in sVectors) {
      double vectorV = sumOfVectorS == 0 ? 0 : sv['vectorS'] / sumOfVectorS;
      results.add({
        'alternative': sv['alternative'],
        'score': vectorV,
        'normalized': sv['details'], // Store details for completeness
      });
    }

    // 4. Sort descending by score
    results.sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));
    
    ranking = results;
    notifyListeners();
  }
}
