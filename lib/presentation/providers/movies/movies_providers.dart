

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_respository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final nowPlayingMoviesProvider = StateNotifierProvider<MoviesNotifier, List<Movie>> ((ref) {
  final fetchMoreMovies = ref.watch( movieRepositoryProvider ).getNowPlaing;
  return MoviesNotifier(
    fetchMoreMovie: fetchMoreMovies
  );
});

final popularMoviesProvider = StateNotifierProvider<MoviesNotifier, List<Movie>> ((ref) {
  final fetchMoreMovies = ref.watch( movieRepositoryProvider ).getPopular;
  return MoviesNotifier(
    fetchMoreMovie: fetchMoreMovies
  );
});

final upcomingMoviesProvider = StateNotifierProvider<MoviesNotifier, List<Movie>> ((ref) {
  final fetchMoreMovies = ref.watch( movieRepositoryProvider ).getUpComing;
  return MoviesNotifier(
    fetchMoreMovie: fetchMoreMovies
  );
});

final toRatedMoviesProvider = StateNotifierProvider<MoviesNotifier, List<Movie>> ((ref) {
  final fetchMoreMovies = ref.watch( movieRepositoryProvider ).getToRated;
  return MoviesNotifier(
    fetchMoreMovie: fetchMoreMovies
  );
});


// upcomingMoviesProvider

// toRatedMoviesProvider


typedef MovieCallback = Future<List<Movie>> Function({int page});

class MoviesNotifier extends StateNotifier<List<Movie>> {
  
  int currentPage = 0;
  bool isLoading = false;
  MovieCallback fetchMoreMovie;
  
  MoviesNotifier({
    required this.fetchMoreMovie,
  }): super([]);

  Future<void> loadNextPage() async {
    if ( isLoading ) return;

    isLoading = true;
    currentPage++;
    final List<Movie> movies = await fetchMoreMovie(page: currentPage);
    state = [...state, ...movies];
    await Future.delayed( const Duration(milliseconds: 300));
    isLoading = false;

  }

}