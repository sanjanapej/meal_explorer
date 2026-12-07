import 'package:flutter/material.dart';

import '../models/meal.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.meal});
  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Hero(
                tag: 'meal-${meal.id}',
                child: meal.thumbnail.isEmpty
                    ? const SizedBox(height: 200, child: Icon(Icons.restaurant))
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(meal.thumbnail,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.broken_image)),
                      ),
              ),
              const SizedBox(height: 16),
              Text('${meal.area} • ${meal.category}',
                  style: theme.textTheme.titleMedium),
              const SizedBox(height: 16),
              Text('Ingredients', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              for (final i in meal.ingredients) Text('• $i'),
              const SizedBox(height: 16),
              Text('Instructions', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(meal.instructions),
            ],
          ),
        ),
      ),
    );
  }
}
