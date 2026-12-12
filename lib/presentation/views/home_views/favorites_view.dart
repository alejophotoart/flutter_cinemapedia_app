import 'package:material_ui/material_ui.dart';

class FavoritesView extends StatelessWidget {
   
  const FavoritesView({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites Views'),
      ),
      body: const Center(
        child: Text('Favoritos'),
      ),
    );
  }
}