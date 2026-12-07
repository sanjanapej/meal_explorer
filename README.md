# Recipe Explorer

**Pitch:** My app is designed as a way to be able to search recipies, from all around the world. The features that I want to integrate include a 'favorites' function, and 'skip' feature and the ability to tap for ingedients and instructions.

![Main Menu]](<Screenshots/Screenshot 2026-12-05 at 4.19.56 PM.png>)
![Search Bar Menu]](<Screenshots/Screenshot 2026-12-05 at 4.39.51 PM.png>)
![Favorites Menu](<Screenshots/Screenshot 2026-12-05 at 4.41.14 PM.png>)
![Recipe and Ingredient List](<Screenshots/Screenshot 2026-12-05 at 4.43.26 PM.png>)

## Data source
[TheMealDB](https://www.themealdb.com/api.php) public REST API (`search.php?s=`). I used no API for this project. 

## Advanced features
1. **Gesture** - `Dismissible` swipe right = favorite and then swipe left = skip.
2. **Animation** - cards open up in same tab, and there is a back feature to go back to the recipe list (`TweenAnimationBuilder`), heart icon animation for favorites(`AnimatedSwitcher`), `Hero` transition using the image to the recipe screen
Attempting a haptic feedback with the slide feature

## Architecture (MVVM)

```
 Views (lib/views)                ViewModel (lib/viewmodels)           Model/Service
 ┌───────────────────┐  watch()   ┌──────────────────────────┐  uses  ┌─────────────────────┐
 │ HomeScreen        │──────────▶ │ MealListViewModel        │──────▶ │ MealRepository      │
 │ DetailScreen      │ ◀───────── │  - immutable MealListState│       │  └ MealService (http)│
 │ FavoritesScreen   │ commands:  │  - search/toggleFav/skip │        │ Meal (data only)    │
 │ MealCard          │ search()…  └──────────────────────────┘        └─────────────────────┘
 └───────────────────┘                  Provider (ChangeNotifier)
```

- **Async:** `async/await` for network, JSON parsing offloaded with `compute()` in a background isolate.
- **States:** loading, success, empty, error (with Retry), pull-to-refresh.
- **Polish:** Material 3 theme (light/dark), text scaling supported, contrast-safe colors, Semantics labels, responsive max-width layout, app icon + splash via `flutter_launcher_icons` / `flutter_native_splash`.

## Build & run
```bash
flutter pub get
dart run flutter_launcher_icons
dart run flutter_native_splash:create
flutter run            # Android or iOS device/emulator
```

## Tests
```bash
flutter test
```
4 widget tests (loading, success, empty, error) + 4 ViewModel unit tests.
