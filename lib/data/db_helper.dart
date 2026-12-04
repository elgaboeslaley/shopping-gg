import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('shopping_gg.db');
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
    try {
      // 1. Módulo de Usuarios (3 Roles: Administrador, Vendedor, Cliente)
      await db.execute('''
        CREATE TABLE users (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT NOT NULL,
          email TEXT NOT NULL,
          rol TEXT NOT NULL 
        )
      ''');

      // 2. Módulo de Categorías
      await db.execute('''
        CREATE TABLE categories (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT NOT NULL
        )
      ''');

      // 3. Módulo de Productos (Inventario / Stock)
      await db.execute('''
        CREATE TABLE products (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT NOT NULL,
          precio REAL NOT NULL,
          stock INTEGER NOT NULL,
          categoriaId INTEGER,
          FOREIGN KEY (categoriaId) REFERENCES categories (id)
        )
      ''');

      // 4. Módulo de Proveedores
      await db.execute('''
        CREATE TABLE suppliers (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT NOT NULL,
          telefono TEXT NOT NULL
        )
      ''');

      // 5. Módulo de Ventas / Pedidos
      await db.execute('''
        CREATE TABLE sales (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          producto TEXT NOT NULL,
          cantidad INTEGER NOT NULL,
          total REAL NOT NULL,
          fecha TEXT NOT NULL
        )
      ''');

      print("✅ Base de datos SQLite creada exitosamente.");
    } catch (e) {
      print("❌ Error al crear la base de datos: $e");
    }
  }

  // --- MÉTODOS CRUD GENÉRICOS CON LOGGING ---
  
  Future<int> insertData(String table, Map<String, dynamic> row) async {
    try {
      final db = await instance.database;
      final id = await db.insert(table, row);
      print("📝 [INSERT] Tabla '$table' con ID: $id");
      return id;
    } catch (e) {
      print("❌ [ERROR INSERT] en '$table': $e");
      return -1;
    }
  }

  Future<List<Map<String, dynamic>>> queryAllRows(String table) async {
    try {
      final db = await instance.database;
      final result = await db.query(table);
      print("🔍 [READ] Obtenidos ${result.length} registros de '$table'");
      return result;
    } catch (e) {
      print("❌ [ERROR READ] en '$table': $e");
      return [];
    }
  }

  Future<int> deleteData(String table, int id) async {
    try {
      final db = await instance.database;
      final count = await db.delete(table, where: 'id = ?', whereArgs: [id]);
      print("🗑️ [DELETE] Eliminado registro ID $id en '$table'");
      return count;
    } catch (e) {
      print("❌ [ERROR DELETE] en '$table': $e");
      return 0;
    }
  }
}