
import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MovieRepository {

  Future<List<Movie>> getNowPlaing({int page = 1});

}