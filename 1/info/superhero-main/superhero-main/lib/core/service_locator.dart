import 'package:get_it/get_it.dart';
import 'package:superhero/features/home/application/get_heroes_use_case.dart';
import 'package:superhero/features/home/domain/hero_repository.dart';
import 'package:superhero/features/home/infrastructure/remote/hero_api.dart';
import 'package:superhero/features/home/infrastructure/hero_repository_impl.dart';
import 'package:superhero/features/home/presentation/home_view_model.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<HeroApi>(() => HeroApi());

  getIt.registerLazySingleton<HeroRepository>(
    () => HeroRepositoryImpl(api: getIt<HeroApi>()),
  );

  getIt.registerLazySingleton<GetHeroesUseCase>(
    () => GetHeroesUseCase(repository: getIt<HeroRepository>()),
  );

  getIt.registerFactory<HomeViewModel>(
    () => HomeViewModel(getHeroes: getIt<GetHeroesUseCase>()),
  );
}
