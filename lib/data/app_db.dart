import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

Future<Database> openAppDb() async {
  final path = join(await getDatabasesPath(), 'marketplace.db');
  return openDatabase(
    path,
    version: 1,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE products(
          id TEXT PRIMARY KEY,
          seller_id TEXT NOT NULL,
          seller_name TEXT NOT NULL,
          is_seller_verified INTEGER NOT NULL DEFAULT 0,
          title TEXT NOT NULL,
          category TEXT NOT NULL,
          price REAL NOT NULL CHECK(price BETWEEN 100 AND 100000000),
          condition TEXT NOT NULL,
          campus_location TEXT NOT NULL,
          is_sold INTEGER NOT NULL DEFAULT 0
        )
      ''');
    },
  );
}