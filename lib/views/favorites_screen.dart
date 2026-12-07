import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/meal_list_viewmodel.dart';
import 'detail_screen.dart';
import 'meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MealListViewModel>();
    final favs = vm.state.favorites;
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favs.isEmpty
          ? const Center(child: Text('No favorites yet. Swipe right on a recipe!'))
          : ListView.builder(
              itemCount: favs.length,
              itemBuilder: (context, i) => MealCard(
                meal: favs[i],
                isFavorite: true,
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => DetailScreen(meal: favs[i]))),
              ),
            ),
    );
  }
}
