import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/category_words..dart';

class DBHelper {
  static final DBHelper instance = DBHelper._internal();
  static Database? _database;

  DBHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'arabic_lexica.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE categories(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL
          )
        ''');
        await db.execute('''
CREATE TABLE users(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT UNIQUE,
  password TEXT
)
''');
      },
    );
  }

  Future<void> insertCategory(LearningCategory category) async {
    final db = await database;
    await db.insert('categories', category.toMap());
  }

  Future<List<LearningCategory>> getCategories() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('categories');

    return maps.map((e) => LearningCategory.fromMap(e)).toList();
  }

  Future<bool> registerUser(String email, String password) async {
    final db = await database;
    try {
      await db.insert('users', {'email': email, 'password': password});
      return true;
    } catch (e) {
      return false; // пользователь уже есть
    }
  }

  Future<bool> loginUser(String email, String password) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return result.isNotEmpty;
  }
}
