
import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  
  List<Meal> searchResults = [];
  bool isLoading = false;
  String errorMessage = '';

  Future<void> searchMeals() async {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = '';
      searchResults = [];
    });

    try {
      final results = await MealApi.searchMeals(query);

      setState(() {
        searchResults = results;
        isLoading = false;
      });

    } catch (error) {
      setState(() {
        errorMessage = error.toString();
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Recipes'),
        backgroundColor: const Color.fromARGB(255, 98, 100, 121),
        foregroundColor: Colors.cyan,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: const InputDecoration(
                hintText: 'Enter meal name...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value){
                searchMeals();
              },
            ),

             const SizedBox(height: 12.0),

             SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: searchMeals,
                child: const Text('Search')
              ),
             ),

             const SizedBox(height: 12.0),

             Expanded(
              child: isLoading
                ? const Center(
                  child: CircularProgressIndicator(),
                )
                : errorMessage.isNotEmpty
                ? Center(
                  child: Text(errorMessage),
                )
                : searchResults.isEmpty
                ? const Center(
                  child: Text('Search for your favourite recipes'),
                ) 
                : GridView.builder(
                  itemCount: searchResults.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ), 
                  itemBuilder: (context, index) {
                    final meal = searchResults[index];

                    return GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context, 
                          MaterialPageRoute(
                            builder: (context) => MealDetailScreen(
                              mealId: meal.id,
                            ),
                              ),
                          );
                      },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Image.network(
                                meal.image,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                meal.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                 ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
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
