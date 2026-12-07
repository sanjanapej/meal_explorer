import 'package:flutter_test/flutter_test.dart';
import 'package:meal_explorer/viewmodels/meal_list_viewmodel.dart';

import 'fakes.dart';

void main() {
  group('MealListViewModel', () {
    test('search success -> success state with meals', () async {
      final vm = MealListViewModel(FakeRepo((_) async => [sampleMeal]));
      await vm.search('pasta');
      expect(vm.state.status, LoadStatus.success);
      expect(vm.state.meals.length, 1);
    });

    test('search with no results -> empty state', () async {
      final vm = MealListViewModel(FakeRepo((_) async => []));
      await vm.search('zzz');
      expect(vm.state.status, LoadStatus.empty);
    });

    test('search failure -> error state', () async {
      final vm = MealListViewModel(FakeRepo((_) async => throw Exception('x')));
      await vm.search('pasta');
      expect(vm.state.status, LoadStatus.error);
      expect(vm.state.errorMessage, isNotNull);
    });

    test('toggleFavorite adds then removes', () async {
      final vm = MealListViewModel(FakeRepo((_) async => [sampleMeal]));
      vm.toggleFavorite(sampleMeal);
      expect(vm.isFavorite(sampleMeal), true);
      vm.toggleFavorite(sampleMeal);
      expect(vm.isFavorite(sampleMeal), false);
    });
  });
}
