import 'package:superhero/features/home/domain/hero.dart';
import 'package:superhero/features/home/domain/hero_repository.dart';
import 'package:superhero/features/home/domain/power_stats.dart';
import 'package:superhero/features/home/infrastructure/remote/hero_api.dart';
import 'package:superhero/features/home/infrastructure/remote/hero_dto.dart';

class HeroRepositoryImpl implements HeroRepository {
  final HeroApi _api;

  const new({required this._api});

  @override
  Future<List<Hero>> getHeroes(String query) async {
    List<HeroDto> dtos = await _api.searchHeroes(query);
    return dtos
        .map(
          (dto) => Hero(
            id: dto.id,
            name: dto.name,
            powerStats: PowerStats(
              intelligence: dto.powerStats.intelligence,
              strength: dto.powerStats.strength,
              speed: dto.powerStats.speed,
              durability: dto.powerStats.durability,
              power: dto.powerStats.power,
              combat: dto.powerStats.combat,
            ),
            image: dto.image.url,
          ),
        )
        .toList();
  }
}
