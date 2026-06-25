import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:toko_elektronik/model/servis.dart'; 

class DbHelper {
  static final DbHelper _instance = DbHelper._internal();
  static Database? _database;

  // Inisialisasi nama tabel dan kolom
  final String tableName = 'tableServis';
  final String columnId = 'id';
  final String columnNama = 'nama';
  final String columnAlamat = 'alamat';
  final String columnNoHp = 'noHp';
  final String columnNamaBarang = 'namaBarang';
  final String columnJenisKerusakan = 'jenisKerusakan';
  final String columnKategoriBarang = 'kategoriBarang';
  final String columnKategoriKerusakan = 'kategoriKerusakan';
  final String columnTanggalMasuk = 'tanggalMasuk';
  final String columnJamMasuk = 'jamMasuk';
  final String columnHariMasuk = 'hariMasuk';
  final String columnGambar = 'gambar';

  DbHelper._internal();
  factory DbHelper() => _instance;

  // Cek apakah database sudah ada
  Future<Database?> get _db async {
    if (_database != null) {
      return _database;
    }
    _database = await _initDb();
    return _database;
  }

  // Inisialisasi database
  Future<Database?> _initDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'pegawai.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // Membuat tabel dan field-fieldnya
  Future<void> _onCreate(Database db, int version) async {
    var sql = "CREATE TABLE $tableName("
        "$columnId INTEGER PRIMARY KEY, "
        "$columnNama TEXT, "
        "$columnAlamat TEXT, "
        "$columnNoHp TEXT, "
        "$columnNamaBarang TEXT, "
        "$columnJenisKerusakan TEXT, "
        "$columnKategoriBarang TEXT, "
        "$columnKategoriKerusakan TEXT, "
        "$columnTanggalMasuk TEXT, "
        "$columnJamMasuk TEXT, "
        "$columnHariMasuk TEXT, "
        "$columnGambar TEXT)";
    await db.execute(sql);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE $tableName ADD COLUMN $columnKategoriBarang TEXT');
      await db.execute('ALTER TABLE $tableName ADD COLUMN $columnKategoriKerusakan TEXT');
      await db.execute('ALTER TABLE $tableName ADD COLUMN $columnTanggalMasuk TEXT');
      await db.execute('ALTER TABLE $tableName ADD COLUMN $columnJamMasuk TEXT');
      await db.execute('ALTER TABLE $tableName ADD COLUMN $columnHariMasuk TEXT');
    }
  }

  // INSERT: Menambah data servis
  Future<int?> saveServis(Servis servis) async {
    var dbClient = await _db;
    return await dbClient!.insert(tableName, servis.toMap());
  }

  // READ: Mengambil semua data servis
  Future<List?> getAllServis() async {
    var dbClient = await _db;
    var result = await dbClient!.query(
      tableName,
      columns: [
        columnId,
        columnNama,
        columnAlamat,
        columnNoHp,
        columnNamaBarang,
        columnJenisKerusakan,
        columnKategoriBarang,
        columnKategoriKerusakan,
        columnTanggalMasuk,
        columnJamMasuk,
        columnHariMasuk,
        columnGambar,
      ],
      orderBy: '$columnId DESC',
    );

    return result.toList();
  }

  // UPDATE: Memperbarui data servis
  Future<int?> updateServis(Servis servis) async {
    var dbClient = await _db;
    return await dbClient!.update(
      tableName, 
      servis.toMap(), 
      where: '$columnId = ?', 
      whereArgs: [servis.id]
    );
  }

  // DELETE: Menghapus data servis
  Future<int?> deleteServis(int id) async {
    var dbClient = await _db;
    return await dbClient!.delete(
      tableName, 
      where: '$columnId = ?', 
      whereArgs: [id]
    );
  }
}