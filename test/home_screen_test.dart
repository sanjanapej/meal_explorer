import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meal_explorer/models/meal.dart';
import 'package:meal_explorer/viewmodels/meal_list_viewmodel.dart';
import 'package:meal_explorer/views/home_screen.dart';
import 'package:provider/provider.dart';

import 'fakes.dart';

Widget wrap(MealListViewModel vm) => ChangeNotifierProvider.value(
      value: vm,
      child: const MaterialApp(home: HomeScreen()),
    );

void main() {
  testWidgets('shows loading indicator while fetching', (tester) async {
    final completer = Completer<List<Meal>>();
    final vm = MealListViewModel(FakeRepo((_) => completer.future));
    vm.search('pasta');
    await tester.pumpWidget(wrap(vm));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    completer.complete([]);
    await tester.pumpAndSettle();
  });

  testWidgets('shows meals on success', (tester) async {
    final vm = MealListViewModel(FakeRepo((_) async => [sampleMeal]));
    await vm.search('pasta');
    await tester.pumpWidget(wrap(vm));
    await tester.pumpAndSettle();
    expect(find.text('Test Pasta'), findsOneWidget);
  });

  testWidgets('shows empty state', (tester) async {
    final vm = MealListViewModel(FakeRepo((_) async => []));
    await vm.search('zzz');
    await tester.pumpWidget(wrap(vm));
    expect(find.textContaining('No recipes found'), findsOneWidget);
  });

  testWidgets('shows error state with retry button', (tester) async {
    final vm = MealListViewModel(FakeRepo((_) async => throw Exception('x')));
    await vm.search('pasta');
    await tester.pumpWidget(wrap(vm));
    expect(find.text('Retry'), findsOneWidget);
  });
}
