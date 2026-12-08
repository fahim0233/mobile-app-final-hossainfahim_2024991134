
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String favoritesKey = 'favorite_meals';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString(favoritesKey);

    if (savedData == null) {
      return [];
    }

    final List data = jsonDecode(savedData);

    return data.map((item) {
      return Meal.fromJson(item);
    }).toList();
  }

  Future<void> saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();

    final data = meals.map((meal) {
      return meal.toJson();
    }).toList();

    await prefs.setString(
      favoritesKey,
      jsonEncode(data),
    );
  }
}
