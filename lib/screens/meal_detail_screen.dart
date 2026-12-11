
import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import 'meal_detail_screen.dart';

class MealDetailScreen extends StatefulWidget{
  final String mealId;

  const MealDetailScreen({
    super.key,
    required this.mealId,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
  
  }
  
  class _MealDetailScreenState extends State<MealDetailScreen>{
  Meal? meal;
  bool isLoading = true;
  String errorMessage = '';
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    loadMealDetails();
    loadFavoriteStatus();
  }

  Future<void> loadMealDetails() async {
    try{
      print('Selected meal ID: ${widget.mealId}');

      final result = await MealApi.fetchMealDetails(widget.mealId);
      print('Result is null: ${result == null}');

      setState(() {
        meal = result;
        isLoading = false;
      });
      print('Meal stored: ${meal?.name}');

    } catch (error) {
      print('Meal loading error: $error');

      setState(() {
        errorMessage = error.toString();
        isLoading = false;
      });
    }
  }

  Future<void> loadFavoriteStatus() async {
    final favorite = await FavoritesStorage.isFavorite(widget.mealId);

    if (!mounted) return;

    setState(() {
      isFavorite = favorite;
    });
  }

  Future<void> toggleFavorite() async {
    if (meal == null) return;

    if (isFavorite){
      await FavoritesStorage.removeFavorite(meal!.id);
    } else {
      await FavoritesStorage.addFavorite(meal!.id);
    }

    final savedIds = await FavoritesStorage.getFavorites();
    print('Saved favorite IDs: $savedIds');

      setState(() {
        isFavorite = !isFavorite;
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Details'),
        actions: [
          IconButton(
            onPressed: toggleFavorite,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(),)

          : errorMessage.isNotEmpty
              ? Center(
                child: Text(errorMessage),
              )

              : meal == null
                  ? const Center(
                    child: Text('Meal not found'),
                  )
                  
                  : SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              meal!.image,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                            ),

                          ),
                          const SizedBox(height: 16),
                          Text(
                            meal!.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${meal!.category} . ${meal!.area}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 16),

                          const Text(
                            'Ingredients',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          ...List.generate(meal!.ingredients.length, 
                          (index) => Padding(
                            padding: const EdgeInsets.only(bottom: 8,),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    meal!.ingredients[index],                                  
                                  ),
                                ),

                                Text(
                                  meal!.measures[index],
                                    ),
                                      ],
                                      ),
                                     ),
                                    ),

                          const SizedBox(height: 16),

                          const Text(
                            'Instructions',
                            style: TextStyle(
                              fontSize: 18,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            meal!.instructions,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),          
                        ],
                      ),
                    ),
                  ),

    );
  }

}
