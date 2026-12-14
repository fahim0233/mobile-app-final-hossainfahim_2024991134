
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  test('Meal should be created from JSON', () {
    final json = {
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken',
      'strMealThumb': 'https://example.com/chicken.jpg',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strInstructions': 'Cook the chicken.',
      'ingredients': ['1 cup Chicken'],
    };

    final meal = Meal.fromJson(json);

    expect(meal.id, '52772');
    expect(meal.name, 'Teriyaki Chicken');
    expect(meal.category, 'Chicken');
    expect(meal.area, 'Japanese');
    expect(meal.ingredients.length, 1);
  });
  test('Meal should handle missing optional fields', () {
    final json = {
      'idMeal': '12345',
      'strMeal': 'Chicken Curry',
    };

    final meal = Meal.fromJson(json);

    expect(meal.id, '12345');
    expect(meal.name, 'Chicken Curry');
    expect(meal.image, '');
    expect(meal.category, '');
    expect(meal.area, '');
    expect(meal.instructions, '');
    expect(meal.ingredients, isEmpty);
  });
}
