/// MODEL: data representation only. No logic besides parsing.
class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.thumbnail,
    required this.instructions,
    required this.ingredients,
  });

  final String id;
  final String name;
  final String category;
  final String area;
  final String thumbnail;
  final String instructions;
  final List<String> ingredients;

  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final name = (json['strIngredient$i'] as String?)?.trim() ?? '';
      final measure = (json['strMeasure$i'] as String?)?.trim() ?? '';
      if (name.isNotEmpty) {
        ingredients.add(measure.isEmpty ? name : '$measure $name');
      }
    }
    return Meal(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Unknown',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      thumbnail: json['strMealThumb'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      ingredients: List.unmodifiable(ingredients),
    );
  }
}
