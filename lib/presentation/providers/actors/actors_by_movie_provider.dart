import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';


final actorsByMovieProvider = StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>((ref) { 
  final actorsRepository = ref.watch( actorsRespositoryProvider );
  return ActorsByMovieNotifier(getActors: actorsRepository.getActorsByMovie);
});

/*
{
  '27343': <Actors>[],
  '65432': <Actors>[],
  '87853': <Actors>[],
  '97135': <Actors>[],
}
*/

typedef GetActorsCallback = Future<List<Actor>>Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map <String, List<Actor>>> {

  final GetActorsCallback getActors;

  ActorsByMovieNotifier({
    required this.getActors,
  }): super({});

  Future<void> loadActors( String movieId ) async  {
    if ( state[movieId] != null ) return;

    final List<Actor> actors = await getActors(movieId);

    state = {...state, movieId: actors};

  }

}