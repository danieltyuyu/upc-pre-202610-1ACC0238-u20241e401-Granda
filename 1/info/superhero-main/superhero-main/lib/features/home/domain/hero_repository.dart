import 'package:superhero/features/home/domain/hero.dart';

abstract class HeroRepository {
  Future<List<Hero>> getHeroes(String query);
}