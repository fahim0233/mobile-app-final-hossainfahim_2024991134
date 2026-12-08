
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final String mealId;

  const RecipeDetailsScreen({
    super.key,
    required this.mealId,
  });

  @override
  State<RecipeDetailsScreen> createState() =>
      _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  final MealApi api = MealApi();
  final FavoritesStorage storage = FavoritesStorage();

  Meal? meal;
  bool loading = true;
  bool isFavorite = false;
  bool updatingFavorite = false;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadRecipe();
  }

  Future<void> loadRecipe() async {
    setState(() {
      loading = true;
      error = '';
    });

    try {
      final result = await api.fetchMealDetails(widget.mealId);

      if (!mounted) return;

      if (result == null) {
        setState(() {
          meal = null;
          loading = false;
          error = 'Recipe not found.';
        });
        return;
      }

      final favorites = await storage.loadFavorites();

      if (!mounted) return;

      setState(() {
        meal = result;
        isFavorite =
            favorites.any((item) => item.id == result.id);
        loading = false;
        error = '';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        error = 'Unable to load recipe. Please try again.';
      });
    }
  }

  Future<void> toggleFavorite() async {
    if (meal == null || updatingFavorite) return;

    setState(() {
      updatingFavorite = true;
    });

    try {
      final favorites = await storage.loadFavorites();

      if (isFavorite) {
        favorites.removeWhere((item) => item.id == meal!.id);
      } else {
        favorites.add(meal!);
      }

      await storage.saveFavorites(favorites);

      if (!mounted) return;

      setState(() {
        isFavorite = !isFavorite;
        updatingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavorite
                ? 'Added to Favorites!'
                : 'Removed from Favorites!',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        updatingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to update favorites. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        backgroundColor: Colors.orange,
        actions: [
          if (!loading && meal != null)
            IconButton(
              onPressed: updatingFavorite ? null : toggleFavorite,
              icon: updatingFavorite
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.white,
                    ),
            ),
        ],
      ),

      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )

          : error.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          error,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: loadRecipe,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )

              : meal == null
                  ? const Center(
                      child: Text('Recipe not found.'),
                    )

                  : SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.network(
                                meal!.image,
                                width: double.infinity,
                                height: 230,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }

                                  return const SizedBox(
                                    height: 230,
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                },
                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return const SizedBox(
                                    height: 230,
                                    child: Center(
                                      child: Icon(
                                        Icons.restaurant,
                                        size: 60,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 16),

                            Text(
                              meal!.name,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              '${meal!.category} • ${meal!.area}',
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 24),

                            const Text(
                              'Ingredients',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            if (meal!.ingredients.isEmpty)
                              const Text('No ingredients available.')
                            else
                              ...meal!.ingredients.map(
                                (ingredient) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.check_circle,
                                        color: Colors.orange,
                                        size: 19,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          ingredient,
                                          style: const TextStyle(
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                            const SizedBox(height: 24),

                            const Text(
                              'Cooking Instructions',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              meal!.instructions.isEmpty
                                  ? 'No cooking instructions available.'
                                  : meal!.instructions,
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
    );
  }
}
