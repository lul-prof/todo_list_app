import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/todos_model.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._constructor();
  static Database? _database;

  factory DatabaseService()=>_instance;

  DatabaseService._constructor();

  //!get database on startup and create if null
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'todos.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE todos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        isCompleted INTEGER NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  // CREATE
  Future<int> insertTodo(Todo todo) async {
    Database db = await database;
    return await db.insert('todos', todo.toMap());
  }

   // READ
  Future<List<Todo>> getAllTodos() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('todos',
        orderBy: 'createdAt DESC');
    return List.generate(maps.length, (i) => Todo.fromMap(maps[i]));
  }

  // UPDATE
  Future<int> updateTodo(Todo todo) async {
    Database db = await database;
    return await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  // DELETE
  Future<int> deleteTodo(int id) async {
    Database db = await database;
    return await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Toggle completion status
  Future<int> toggleTodoStatus(int id, bool isCompleted) async {
    Database db = await database;
    return await db.update(
      'todos',
      {'isCompleted': isCompleted ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }


}

