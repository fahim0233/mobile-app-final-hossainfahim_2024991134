
class Meal {
  final String id;
  final String name;
  final String image;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];

    if (json['ingredients'] is List) {
      ingredients = List<String>.from(json['ingredients']);
    } else {
      for (int i = 1; i <= 20; i++) {
        String ingredient =
            json['strIngredient$i']?.toString().trim() ?? '';

        String measure =
            json['strMeasure$i']?.toString().trim() ?? '';

        if (ingredient.isNotEmpty) {
          ingredients.add('$measure $ingredient'.trim());
        }
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': image,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
      'ingredients': ingredients,
    };
  }
}
