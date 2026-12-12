
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import 'recipe_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi api = MealApi();
  final TextEditingController controller = TextEditingController();

  List<Meal> meals = [];
  bool loading = false;
  bool searched = false;
  String error = '';

  Future<void> searchMeals(String name) async {
    if (name.trim().isEmpty) {
      setState(() {
        meals = [];
        error = '';
        searched = false;
      });
      return;
    }

    setState(() {
      loading = true;
      error = '';
      searched = true;
    });

    try {
      final result = await api.searchMeals(name.trim());

      if (!mounted) return;

      setState(() {
        meals = result;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = 'Unable to search. Please try again.';
        loading = false;
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Recipes'),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              onSubmitted: searchMeals,
              decoration: InputDecoration(
                hintText: 'Search meal name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    controller.clear();

                    setState(() {
                      meals = [];
                      error = '';
                      searched = false;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: loading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : error.isNotEmpty
                      ? Center(
                          child: Text(error),
                        )
                      : meals.isEmpty
                          ? Center(
                              child: Text(
                                searched
                                    ? 'No recipes found. Try another name.'
                                    : 'Search for a recipe.',
                              ),
                            )
                          : ListView.builder(
                              itemCount: meals.length,
                              itemBuilder: (context, index) {
                                final meal = meals[index];

                                return Card(
                                  child: ListTile(
                                    contentPadding:
                                        const EdgeInsets.all(10),
                                    leading: Image.network(
                                      meal.image,
                                      width: 75,
                                      height: 75,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return const Icon(
                                          Icons.restaurant,
                                          size: 40,
                                        );
                                      },
                                    ),
                                    title: Text(
                                      meal.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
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
            ),
          ],
        ),
      ),
    );
  }
}
