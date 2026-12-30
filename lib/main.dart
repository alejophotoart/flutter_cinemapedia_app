import 'package:cinemapedia/config/router/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

// import 'package:cinemapedia/config/database/database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await db.into(db.favoriteMovies).insert(
  //   FavoriteMoviesCompanion.insert(
  //     movieId: 1, 
  //     backdropPath: 'brackdropPath.png', 
  //     originalTitle: 'My first movie', 
  //     posterPath: 'PosterPath.png', 
  //     title: 'Mi primera pelicula'
  //   )
  // );
  // final deleteQuery = db.delete(db.favoriteMovies);
  // await deleteQuery.go();

  // final moviesQuery = await db.select(db.favoriteMovies).get();
  // print('movies: $moviesQuery');

  await dotenv.load(fileName: 'config.env');
  
  runApp(
    const ProviderScope(child: MainApp())
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );
  }
}
