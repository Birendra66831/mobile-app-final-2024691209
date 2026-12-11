
import 'package:material_ui/material_ui.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(' My Favourites'),
      ),
      body: const Center(
        child: Text('Your favourite recipes will appear here.'),
      ),
    );
  }
}