import 'package:flutter/foundation.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';

enum LoadStatus { loading, success, empty, error }

/// Immutable state exposed to the Views.
@immutable
class MealListState {
  const MealListState({
    this.status = LoadStatus.loading,
    this.meals = const [],
    this.favorites = const [],
    this.query = '',
    this.errorMessage,
  });

  final LoadStatus status;
  final List<Meal> meals;
  final List<Meal> favorites;
  final String query;
  final String? errorMessage;

  MealListState copyWith({
    LoadStatus? status,
    List<Meal>? meals,
    List<Meal>? favorites,
    String? query,
    String? errorMessage,
  }) =>
      MealListState(
        status: status ?? this.status,
        meals: meals ?? this.meals,
        favorites: favorites ?? this.favorites,
        query: query ?? this.query,
        errorMessage: errorMessage,
      );
}

/// VIEWMODEL: business logic + async orchestration. No Flutter widgets.
class MealListViewModel extends ChangeNotifier {
  MealListViewModel(this._repo);
  final MealRepository _repo;

  MealListState _state = const MealListState();
  MealListState get state => _state;

  void _emit(MealListState s) {
    _state = s;
    notifyListeners();
  }

  bool isFavorite(Meal m) => _state.favorites.any((f) => f.id == m.id);

  // Command: search
  Future<void> search(String query) async {
    final q = query.trim();
    if (q.isEmpty) return;
    _emit(_state.copyWith(status: LoadStatus.loading, query: q));
    try {
      final meals = await _repo.search(q);
      _emit(_state.copyWith(
        status: meals.isEmpty ? LoadStatus.empty : LoadStatus.success,
        meals: List.unmodifiable(meals),
      ));
    } catch (_) {
      _emit(_state.copyWith(
        status: LoadStatus.error,
        errorMessage: 'Could not load recipes. Check your connection.',
      ));
    }
  }

  // Command: favorite / unfavorite
  void toggleFavorite(Meal m) {
    final favs = List<Meal>.from(_state.favorites);
    if (isFavorite(m)) {
      favs.removeWhere((f) => f.id == m.id);
    } else {
      favs.add(m);
    }
    _emit(_state.copyWith(favorites: List.unmodifiable(favs)));
  }

  // Command: skip (remove from the current list)
  void skip(Meal m) {
    final meals = _state.meals.where((x) => x.id != m.id).toList();
    _emit(_state.copyWith(
      meals: List.unmodifiable(meals),
      status: meals.isEmpty ? LoadStatus.empty : LoadStatus.success,
    ));
  }
}
