import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/meal.dart';

/// Abstraction so ViewModels can be unit tested with a fake.
abstract class MealRepository {
  Future<List<Meal>> search(String query);
}

/// Top-level function so it can run in a background isolate via compute().
List<Meal> parseMeals(String body) {
  final data = jsonDecode(body) as Map<String, dynamic>;
  final list = data['meals'] as List<dynamic>?;
  if (list == null) return [];
  return list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList();
}

class MealService implements MealRepository {
  MealService({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;

  @override
  Future<List<Meal>> search(String query) async {
    final uri = Uri.https(
        'www.themealdb.com', '/api/json/v1/1/search.php', {'s': query});
    final res = await _client.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) {
      throw Exception('Server error ${res.statusCode}');
    }
    // JSON parsing happens off the UI thread.
    return compute(parseMeals, res.body);
  }
}
