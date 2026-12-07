import 'package:pet_shop/features/favorites/infrastructure/app_database.dart';
import 'package:pet_shop/features/favorites/infrastructure/favorite_entity.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteDao {
  final AppDatabase _appDatabase;

  const FavoriteDao({required this._appDatabase});

  Future<void> insertFavorite(FavoriteEntity entity) async {
    final db = await _appDatabase.database;
    await db.insert(
      'favorites',
      entity.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavorite(int id) async {
    final db = await _appDatabase.database;
    await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<FavoriteEntity>> getAllFavorites() async {
    final db = await _appDatabase.database;
    final maps = await db.query('favorites', orderBy: 'title ASC');
    return maps.map((map) => FavoriteEntity.fromMap(map)).toList();
  }
}
