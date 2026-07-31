import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('spk_pubg.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
CREATE TABLE criterias (
  id $idType,
  name $textType,
  type $textType,
  weight $realType
)
''');

    await db.execute('''
CREATE TABLE alternatives (
  id $idType,
  name $textType
)
''');

    await db.execute('''
CREATE TABLE assessments (
  id $idType,
  alternative_id $intType,
  criteria_id $intType,
  value $realType,
  FOREIGN KEY (alternative_id) REFERENCES alternatives (id) ON DELETE CASCADE,
  FOREIGN KEY (criteria_id) REFERENCES criterias (id) ON DELETE CASCADE
)
''');

    await _seedDatabase(db);
  }

  Future _seedDatabase(Database db) async {
    // 6 Criterias
    List<Map<String, dynamic>> criterias = [
      {'name': 'Damage', 'type': 'Benefit', 'weight': 0.30},
      {'name': 'Fire Rate', 'type': 'Benefit', 'weight': 0.20},
      {'name': 'Range', 'type': 'Benefit', 'weight': 0.15},
      {'name': 'Recoil', 'type': 'Cost', 'weight': 0.15},
      {'name': 'Magazine Capacity', 'type': 'Benefit', 'weight': 0.10},
      {'name': 'Reload Duration', 'type': 'Cost', 'weight': 0.10},
    ];

    for (var c in criterias) {
      await db.insert('criterias', c);
    }

    // 8 Alternatives
    List<String> alternatives = [
      'M416', 'AKM', 'Beryl M762', 'SCAR-L', 'AUG', 'Groza', 'UMP45', 'Vector'
    ];

    for (var a in alternatives) {
      await db.insert('alternatives', {'name': a});
    }

    // Seed assessments (Dummy values for demonstration)
    // 1: Damage, 2: FireRate, 3: Range, 4: Recoil, 5: MagCap, 6: ReloadDur
    List<Map<String, dynamic>> assessments = [
      // M416
      {'alternative_id': 1, 'criteria_id': 1, 'value': 41.0},
      {'alternative_id': 1, 'criteria_id': 2, 'value': 80.0},
      {'alternative_id': 1, 'criteria_id': 3, 'value': 60.0},
      {'alternative_id': 1, 'criteria_id': 4, 'value': 30.0},
      {'alternative_id': 1, 'criteria_id': 5, 'value': 30.0},
      {'alternative_id': 1, 'criteria_id': 6, 'value': 2.1},
      
      // AKM
      {'alternative_id': 2, 'criteria_id': 1, 'value': 47.0},
      {'alternative_id': 2, 'criteria_id': 2, 'value': 60.0},
      {'alternative_id': 2, 'criteria_id': 3, 'value': 50.0},
      {'alternative_id': 2, 'criteria_id': 4, 'value': 45.0},
      {'alternative_id': 2, 'criteria_id': 5, 'value': 30.0},
      {'alternative_id': 2, 'criteria_id': 6, 'value': 2.9},

      // Beryl M762
      {'alternative_id': 3, 'criteria_id': 1, 'value': 46.0},
      {'alternative_id': 3, 'criteria_id': 2, 'value': 75.0},
      {'alternative_id': 3, 'criteria_id': 3, 'value': 50.0},
      {'alternative_id': 3, 'criteria_id': 4, 'value': 50.0},
      {'alternative_id': 3, 'criteria_id': 5, 'value': 30.0},
      {'alternative_id': 3, 'criteria_id': 6, 'value': 2.9},

      // SCAR-L
      {'alternative_id': 4, 'criteria_id': 1, 'value': 41.0},
      {'alternative_id': 4, 'criteria_id': 2, 'value': 70.0},
      {'alternative_id': 4, 'criteria_id': 3, 'value': 55.0},
      {'alternative_id': 4, 'criteria_id': 4, 'value': 25.0},
      {'alternative_id': 4, 'criteria_id': 5, 'value': 30.0},
      {'alternative_id': 4, 'criteria_id': 6, 'value': 2.2},

      // AUG
      {'alternative_id': 5, 'criteria_id': 1, 'value': 41.0},
      {'alternative_id': 5, 'criteria_id': 2, 'value': 85.0},
      {'alternative_id': 5, 'criteria_id': 3, 'value': 65.0},
      {'alternative_id': 5, 'criteria_id': 4, 'value': 20.0},
      {'alternative_id': 5, 'criteria_id': 5, 'value': 30.0},
      {'alternative_id': 5, 'criteria_id': 6, 'value': 3.0},

      // Groza
      {'alternative_id': 6, 'criteria_id': 1, 'value': 47.0},
      {'alternative_id': 6, 'criteria_id': 2, 'value': 85.0},
      {'alternative_id': 6, 'criteria_id': 3, 'value': 55.0},
      {'alternative_id': 6, 'criteria_id': 4, 'value': 40.0},
      {'alternative_id': 6, 'criteria_id': 5, 'value': 30.0},
      {'alternative_id': 6, 'criteria_id': 6, 'value': 3.0},

      // UMP45
      {'alternative_id': 7, 'criteria_id': 1, 'value': 41.0},
      {'alternative_id': 7, 'criteria_id': 2, 'value': 75.0},
      {'alternative_id': 7, 'criteria_id': 3, 'value': 30.0},
      {'alternative_id': 7, 'criteria_id': 4, 'value': 15.0},
      {'alternative_id': 7, 'criteria_id': 5, 'value': 25.0},
      {'alternative_id': 7, 'criteria_id': 6, 'value': 1.9},

      // Vector
      {'alternative_id': 8, 'criteria_id': 1, 'value': 31.0},
      {'alternative_id': 8, 'criteria_id': 2, 'value': 95.0},
      {'alternative_id': 8, 'criteria_id': 3, 'value': 20.0},
      {'alternative_id': 8, 'criteria_id': 4, 'value': 10.0},
      {'alternative_id': 8, 'criteria_id': 5, 'value': 19.0},
      {'alternative_id': 8, 'criteria_id': 6, 'value': 1.8},
    ];

    for (var assess in assessments) {
      await db.insert('assessments', assess);
    }
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
