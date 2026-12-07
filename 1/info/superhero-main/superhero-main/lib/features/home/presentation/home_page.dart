import 'package:flutter/material.dart';
import 'package:superhero/features/home/presentation/hero_card.dart';
import 'package:superhero/features/home/presentation/home_view_model.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;

class HomePage extends StatelessWidget {
  const new({super.key, required this._viewModel});
  final HomeViewModel _viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        List<hero.Hero> heroes = _viewModel.heroes;
        bool isLoading = _viewModel.isLoading;
        String? errorMessage = _viewModel.errorMessage;
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: TextField(
                    onSubmitted: (query) {
                      _viewModel.searchHeroes(query);
                    },
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                if (isLoading)
                  const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (errorMessage != null)
                  Expanded(child: Center(child: Text(errorMessage)))
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: heroes.length,
                      itemBuilder: (context, index) {
                        final hero.Hero item = heroes[index];
                        return HeroCard(item: item);
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
