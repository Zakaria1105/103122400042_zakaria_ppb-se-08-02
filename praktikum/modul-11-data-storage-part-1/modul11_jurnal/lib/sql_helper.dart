import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart' as sql;

class SQLHelper {
  static Future<void> createTable(sql.Database database) async {
    await database.execute("""
      CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT,
        description TEXT,
        createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )
    """);
  }

  static Future<sql.Database> db() async {
    final dbPath = await sql.getDatabasesPath();
    return sql.openDatabase(
      join(dbPath, 'jurnal_modul11.db'),
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTable(database);
      },
    );
  }

  static Future<int> addItem(String title, String? description) async {
    final database = await SQLHelper.db();
    final data = {'title': title, 'description': description};
    return await database.insert(
      'items',
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
  }

  static Future<List<Map<String, dynamic>>> readItem() async {
    final database = await SQLHelper.db();
    return database.query('items', orderBy: 'id DESC');
  }

  static Future<int> updateItem(
    int id,
    String title,
    String? description,
  ) async {
    final database = await SQLHelper.db();
    final data = {
      'title': title,
      'description': description,
      'createdAt': DateTime.now().toString(),
    };
    return await database.update(
      'items',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<void> deleteItem(int id) async {
    final database = await SQLHelper.db();
    await database.delete('items', where: 'id = ?', whereArgs: [id]);
  }
}
