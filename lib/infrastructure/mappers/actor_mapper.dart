import 'package:wiki_movies/domain/entities/actor.dart';
import 'package:wiki_movies/infrastructure/models/moviedb/credits_response.dart';

class ActorMapper {
  static Actor castToEntity(Cast cast) => 
    Actor(
      id: cast.id,
      name: cast.name,
      profilePath: cast.profilePath == 'No-Profile-Image' 
        ? 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_640.png'
        : cast.profilePath != null && cast.profilePath!.isNotEmpty
          ? 'https://image.tmdb.org/t/p/w500/${cast.profilePath}'
          : '',
      character: cast.character
    );
}