import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // Get all categories
  Future<List<Category>> fetchCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);

    final List categories = data['categories'] ?? [];

    return categories
        .map((json) => Category.fromJson(json))
        .toList();
  }

  // Get meals by category
  Future<List<Meal>> fetchMealsByCategory(
      String category) async {
    final url = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeComponent(category)}',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);

    final List meals = data['meals'] ?? [];

    return meals.map((json) {
      return Meal.fromJson(json);
    }).toList();
  }

  // Get full recipe details
  Future<Meal?> fetchMealDetails(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php?i=$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load recipe details');
    }

    final data = jsonDecode(response.body);

    final List? meals = data['meals'];

    if (meals == null || meals.isEmpty) {
      return null;
    }

    return Meal.fromJson(meals[0]);
  }

  // Search meals by name
  Future<List<Meal>> searchMeals(String name) async {
    final url = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeComponent(name)}',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }

    final data = jsonDecode(response.body);

    final List? meals = data['meals'];

    if (meals == null) {
      return [];
    }

    return meals.map((json) {
      return Meal.fromJson(json);
    }).toList();
  }
}