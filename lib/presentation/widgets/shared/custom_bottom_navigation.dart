import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CustomBottomNavigation extends StatelessWidget {

  final int currentIndex;

  const CustomBottomNavigation({super.key, required this.currentIndex});

  int getCurrentIndex(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;

    switch (location) {
      case '/home/0':
        return 0;
      case '/home/1':
        return 1;
      case '/home/2':
        return 2;
      default:
        return 0;
    }
  }

  void onItemTapped( BuildContext context, int index ) {
    switch (index) {
      case 0:
        context.go('/home/$index');
      break;
      case 1:
        context.go('/home/$index');
      break;
      case 2:
        context.go('/home/$index');
      break;
    }
  }

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return BottomNavigationBar(
      elevation: 0,
      currentIndex: getCurrentIndex(context),
      selectedItemColor: colors.primary,
      unselectedItemColor: colors.onSurfaceVariant,
      onTap: (value) => onItemTapped(context, value),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Inicio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.label_outline),
          activeIcon: Icon(Icons.label),
          label: 'Categorias',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outline),
          activeIcon: Icon(Icons.favorite),
          label: 'Favoritos',
        ),
      ],
    );
  }
}