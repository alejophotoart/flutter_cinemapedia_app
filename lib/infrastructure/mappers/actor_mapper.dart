

import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/credits_response.dart';

class ActorMapper {

  static Actor CastToEntity( Cast cast ) =>
    Actor(
      id: cast.id,
      name: cast.name,
      profilePath: (cast.profilePath != null)
        ? 'https://image.tmdb.org/t/p/w500${cast.profilePath}'
        : 'https://i.pinimg.com/736x/79/e8/9f/79e89fdc173fed118526a1d32e1aac61.jpg',
      character: cast.character,
    );

}