import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // បង្កើត instance មួយដើម្បីហៅប្រើនៅកន្លែងផ្សេង
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // ហៅ Database មកប្រើ (បើមិនទាន់មាន វានឹងបង្កើតថ្មី)
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('traffic_quiz.db');
    return _database!;
  }

  // បង្កើត Database ក្នុងទូរស័ព្ទ
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // បង្កើត Table (កន្លែងនេះសំខាន់)
  Future _createDB(Database db, int version) async {
    // id: លេខរៀង (Auto increment)
    // userName: ឈ្មោះអ្នកប្រឡង
    // score: ពិន្ទុដែលធ្វើបាន
    // date: ថ្ងៃខែឆ្នាំប្រឡង
    await db.execute('''
      CREATE TABLE scores (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userName TEXT,
        score INTEGER,
        date TEXT
      )
    ''');
  }

  // មុខងារទី ១: សម្រាប់បញ្ចូលពិន្ទុថ្មី (Insert)
  Future<int> insertScore(String name, int score) async {
    final db = await instance.database;
    final date = DateTime.now().toString(); // យកម៉ោងបច្ចុប្បន្ន

    return await db.insert('scores', {
      'userName': name,
      'score': score,
      'date': date
    });
  }

  // មុខងារទី ២: សម្រាប់ទាញយកប្រវត្តិទាំងអស់មកមើល (Select All)
  Future<List<Map<String, dynamic>>> getScoreHistory() async {
    final db = await instance.database;
    // ទាញយកទិន្នន័យ ហើយតម្រៀបតាមលេខរៀងថ្មីទៅចាស់ (DESC)
    return await db.query('scores', orderBy: 'id DESC');
  }
}
// ... កូដខាងលើនៅដដែល ...

Future _createDB(Database db, int version) async {
  await db.execute('''
      CREATE TABLE scores (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userName TEXT,
        userAge INTEGER,  // <-- ថែមបន្ទាត់នេះ (កន្លែងទុកអាយុ)
        score INTEGER,
        date TEXT
      )
    ''');
}

// កែមុខងារ Insert ឱ្យទទួលអាយុដែរ
Future<int> insertScore(String name, int age, int score) async { // <-- ថែម int age
  final db = await instance.database;
  final date = DateTime.now().toString();

  return await db.insert('scores', {
    'userName': name,
    'userAge': age, // <-- ដាក់អាយុចូល
    'score': score,
    'date': date
  });
}

// ... កូដខាងក្រោមនៅដដែល ...
