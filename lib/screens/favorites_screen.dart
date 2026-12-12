
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Meal> favoriteMeals = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      final favoriteIds = await FavoritesStorage.getFavorites();
      print('Favorite IDs: $favoriteIds');

      List<Meal> loadedMeals = [];

      for (String id in favoriteIds) {
        final meal = await MealApi.fetchMealDetails(id);

        print('Loaded favorite meal: ${meal?.name}');

        if (meal != null) {
          loadedMeals.add(meal);
        }
      }

      if (!mounted) return;

      print('Total favorite meals loaded: ${loadedMeals.length}');

      setState(() {
        favoriteMeals = loadedMeals;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      

      setState(() {
        errorMessage = error.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        backgroundColor: const Color.fromARGB(255, 98, 100, 121),
        foregroundColor: Colors.cyan,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage.isNotEmpty
              ? Center(child: Text(errorMessage))
              : favoriteMeals.isEmpty
                  ? const Center(
                      child: Text('No favorite recipes yet!'),
                    )
                  : ListView.builder(
                      itemCount: favoriteMeals.length,
                      itemBuilder: (context, index) {
                        final meal = favoriteMeals[index];

                        return ListTile(
                          leading: Image.network(
                            meal.image,
                            width: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(meal.name),
                          trailing: const Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MealDetailScreen(mealId: meal.id),
                              ),
                            );
                          },
                        );
                      },
                    ),
    );
  }
}
