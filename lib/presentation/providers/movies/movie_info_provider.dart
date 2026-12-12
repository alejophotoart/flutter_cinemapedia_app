

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/legacy.dart';

final movieInfoProvider = StateNotifierProvider<MovieMapNotifier, Map<String, Movie>>((ref) { 
  final movieRepository = ref.watch( movieRepositoryProvider );
  return MovieMapNotifier(getMovie: movieRepository.getMovieById);
});

/*
{
  '27343': Movie(),
  '65432': Movie(),
  '87853': Movie(),
  '97135': Movie(),
}
*/

typedef GetMovieCallback = Future<Movie>Function(String movieId);

class MovieMapNotifier extends StateNotifier<Map <String, Movie>> {

  final GetMovieCallback getMovie;

  MovieMapNotifier({
    required this.getMovie,
  }): super({});

  Future<void> loadMotive( String movieId ) async  {
    if ( state[movieId] != null ) return;
    print('Realizando peticion HTTP');
    final movie = await getMovie(movieId);

    state = {...state, movieId: movie};

  }

}