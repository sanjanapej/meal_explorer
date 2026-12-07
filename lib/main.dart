import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/meal_service.dart';
import 'viewmodels/meal_list_viewmodel.dart';
import 'views/home_screen.dart';

void main() => runApp(const MealApp());

class MealApp extends StatelessWidget {
  const MealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MealListViewModel(MealService())..search('chicken'),
      child: MaterialApp(
        title: 'Recipe Explorer',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepOrange, brightness: Brightness.dark),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
