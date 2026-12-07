import 'package:flutter/material.dart';
import 'package:superhero/features/home/application/get_heroes_use_case.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;

class HomeViewModel extends ChangeNotifier {
  final GetHeroesUseCase _getHeroes;

  List<hero.Hero> _heroes = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<hero.Hero> get heroes => _heroes;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  new({required this._getHeroes});

  Future<void> searchHeroes(String query) async {
    _isLoading = true;
    notifyListeners();

    try {
      _heroes = await _getHeroes.execute(query);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
