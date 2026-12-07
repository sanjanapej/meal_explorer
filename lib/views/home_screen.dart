import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/meal.dart';
import '../viewmodels/meal_list_viewmodel.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';
import 'meal_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MealListViewModel>();
    final state = vm.state;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Explorer'),
        actions: [
          IconButton(
            tooltip: 'Favorites (${state.favorites.length})',
            icon: Badge(
              isLabelVisible: state.favorites.isNotEmpty,
              label: Text('${state.favorites.length}'),
              child: const Icon(Icons.favorite),
            ),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen())),
          ),
        ],
      ),
      body: Center(
        // Responsive: content is capped at 700px wide on tablets/landscape.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search recipes (e.g. pasta, beef)',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: vm.search,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('Swipe right to favorite • swipe left to skip',
                    style: Theme.of(context).textTheme.bodySmall),
              ),
              Expanded(child: _body(context, vm)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, MealListViewModel vm) {
    final state = vm.state;
    switch (state.status) {
      case LoadStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case LoadStatus.error:
        return Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 8),
            Text(state.errorMessage ?? 'Something went wrong',
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () => vm.search(state.query),
              child: const Text('Retry'),
            ),
          ]),
        );
      case LoadStatus.empty:
        return const Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.search_off, size: 48),
            SizedBox(height: 8),
            Text('No recipes found. Try another search.'),
          ]),
        );
      case LoadStatus.success:
        return RefreshIndicator(
          onRefresh: () => vm.search(state.query),
          child: ListView.builder(
            itemCount: state.meals.length,
            itemBuilder: (context, i) => _swipeable(context, vm, state.meals[i]),
          ),
        );
    }
  }

  // GESTURE: swipe-to-favorite / swipe-to-skip.
  Widget _swipeable(BuildContext context, MealListViewModel vm, Meal meal) {
    return Dismissible(
      key: ValueKey(meal.id),
      background: _bg(Alignment.centerLeft, Colors.green.shade800,
          Icons.favorite, 'Favorite'),
      secondaryBackground: _bg(Alignment.centerRight, Colors.grey.shade800,
          Icons.close, 'Skip'),
      confirmDismiss: (dir) async {
        if (dir == DismissDirection.startToEnd) {
          HapticFeedback.mediumImpact();
          vm.toggleFavorite(meal);
          return false; // stay in list
        }
        return true;
      },
      onDismissed: (_) {
        HapticFeedback.lightImpact();
        vm.skip(meal);
      },
      child: MealCard(
        meal: meal,
        isFavorite: vm.isFavorite(meal),
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => DetailScreen(meal: meal))),
      ),
    );
  }

  Widget _bg(Alignment align, Color color, IconData icon, String label) =>
      Container(
        color: color,
        alignment: align,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(color: Colors.white)),
          ],
        ),
      );
}
