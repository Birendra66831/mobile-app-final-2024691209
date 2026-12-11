
import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Me'),
        centerTitle: true,
        backgroundColor: Colors.pink.shade300,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.pink.shade100,
              Colors.purple.shade100,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),  
              
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     CircleAvatar(
                      radius: 65,
                      backgroundImage: AssetImage('assets/images/profile.jpg'),
                      backgroundColor: Colors.pink.shade200,
                    ),
                      
                    const SizedBox(height: 20),
                    
                                      
                    const Text(
                      'Shah Birendra',
                      style: TextStyle(fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                      
                    const SizedBox(height: 10),
                      
                    const Text(
                      'Student ID: 2024691209',
                      style: TextStyle(fontSize: 18,
                      fontWeight: FontWeight.bold,),
                    ),
                      
                    const SizedBox(height: 20),
                      
                    const Text(
                      'Discover delicious recipes from around the world!'
                      'Explore new meals, learn about ingredients, '
                        'and save your favorite recipes!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 20),
                    const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite, color: Colors.pink),
                          SizedBox(width: 8),
                          Text(
                            'Made with love',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }
}
