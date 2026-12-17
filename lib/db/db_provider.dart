import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DBProvider {
  DBProvider._();

  static final DBProvider db = DBProvider._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'mybase.db');
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute("""
      CREATE TABLE Person(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mass REAL,
        radius REAL,
        g REAL
      );
    """);
  }

  Future<void> addPerson(Map<String, dynamic> person) async {
    final db = await database;
    await db.insert("Person", person);
  }

  Future<List<Map<String, dynamic>>> getAllPerson() async {
    final db = await database;
    return await db.query("Person");
  }

  Future<int> deletePerson(int id) async {
    final db = await database;
    return await db.delete("Person", where: "id = ?", whereArgs: [id]);
  }
}