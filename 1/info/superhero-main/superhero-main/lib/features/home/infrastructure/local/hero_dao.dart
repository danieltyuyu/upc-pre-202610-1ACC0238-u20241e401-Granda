import 'package:sqflite/sqflite.dart';
import 'package:superhero/features/home/infrastructure/local/app_database.dart';
import 'package:superhero/features/home/infrastructure/local/hero_entity.dart';

class HeroDao {
  final AppDatabase _appDatabase;
  const new({required this._appDatabase});

  Future<void> insertHero(HeroEntity hero) async {
    final db = await _appDatabase.database;
    await db.insert('heroes', {
      'id': hero.id,
      'name': hero.name,
      'image': hero.image,
      'intelligence': hero.intelligence,
      'strength': hero.strength,
      'speed': hero.speed,
      'durability': hero.durability,
      'power': hero.power,
      'combat': hero.combat,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteHero(int id) async {
    final db = await _appDatabase.database;
    await db.delete('heroes', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<HeroEntity>> getAllHeroes() async {
    final db = await _appDatabase.database;
    final List maps = await db.query('heroes');

    return maps.map((map) => HeroEntity.fromMap(map)).toList();
  }
}
