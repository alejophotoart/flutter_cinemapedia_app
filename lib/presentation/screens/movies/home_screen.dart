import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {

  static const String name = 'home_screen';

  final Widget? childView;
   
  const HomeScreen({super.key, required this.childView});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: HomeView(),
      body: childView,
      bottomNavigationBar: CustomBottomNavigation()
    );
  }
}

