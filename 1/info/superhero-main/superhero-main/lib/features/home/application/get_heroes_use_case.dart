import 'package:superhero/features/home/domain/hero.dart';
import 'package:superhero/features/home/domain/hero_repository.dart';

class GetHeroesUseCase {
  final HeroRepository _repository;

  const new({required this._repository});

  Future<List<Hero>> execute(String query) async {
    return await _repository.getHeroes(query);
  }
}
