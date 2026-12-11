
import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';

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

  @override
  void initState() {
    super.initState();
    loadMealDetails();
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Details'),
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
