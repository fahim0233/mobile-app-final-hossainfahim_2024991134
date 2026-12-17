
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'recipe_details_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  final Category category;

  const CategoryMealsScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryMealsScreen> createState() =>
      _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final MealApi api = MealApi();

  List<Meal> meals = [];
  bool loading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    setState(() {
      loading = true;
      error = '';
    });

    try {
      final result =
          await api.fetchMealsByCategory(widget.category.name);

      if (!mounted) return;

      setState(() {
        meals = result;
        loading = false;
        error = '';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        error = 'Unable to load meals. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
        backgroundColor: Colors.deepOrange,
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
                        const Icon(
                          Icons.wifi_off,
                          size: 55,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          error,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: loadMeals,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )

              : meals.isEmpty
                  ? const Center(
                      child: Text(
                        'No meals found.',
                        style: TextStyle(fontSize: 16),
                      ),
                    )

                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: meals.length,
                      itemBuilder: (context, index) {
                        final meal = meals[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          elevation: 3,
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(10),

                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                meal.image,
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,

                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }

                                  return const SizedBox(
                                    width: 90,
                                    height: 90,
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                },

                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return const SizedBox(
                                    width: 90,
                                    height: 90,
                                    child: Icon(
                                      Icons.restaurant,
                                      size: 50,
                                    ),
                                  );
                                },
                              ),
                            ),

                            title: Text(
                              meal.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                            ),

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      RecipeDetailsScreen(
                                    mealId: meal.id,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
    );
  }
}
