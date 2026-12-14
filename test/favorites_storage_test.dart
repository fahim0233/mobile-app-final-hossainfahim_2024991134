
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/services/favorites_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FavoritesStorage storage;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    storage = FavoritesStorage();
  });

  test('Favorites should be saved and loaded', () async {
    final meals = [
      Meal(
        id: '52772',
        name: 'Teriyaki Chicken',
        image: 'https://example.com/chicken.jpg',
      ),
    ];

    await storage.saveFavorites(meals);

    final favorites = await storage.loadFavorites();

    expect(favorites.length, 1);
    expect(favorites.first.id, '52772');
    expect(favorites.first.name, 'Teriyaki Chicken');
  });

  test('Favorites should be empty initially', () async {
    final favorites = await storage.loadFavorites();

    expect(favorites, isEmpty);
  });
  test('Empty favorites should be saved correctly', () async {
  await storage.saveFavorites([]);

  final favorites = await storage.loadFavorites();

  expect(favorites, isEmpty);
});
}
