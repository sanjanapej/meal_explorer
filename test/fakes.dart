import 'package:meal_explorer/models/meal.dart';
import 'package:meal_explorer/services/meal_service.dart';

const sampleMeal = Meal(
  id: '1',
  name: 'Test Pasta',
  category: 'Pasta',
  area: 'Italian',
  thumbnail: '',
  instructions: 'Boil pasta.',
  ingredients: ['200g pasta'],
);

class FakeRepo implements MealRepository {
  FakeRepo(this.handler);
  final Future<List<Meal>> Function(String) handler;
  @override
  Future<List<Meal>> search(String query) => handler(query);
}
