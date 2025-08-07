import 'package:wiki_movies/config/constants/environment.dart';
import 'package:wiki_movies/domain/datasources/actors_datasource.dart';
import 'package:wiki_movies/domain/entities/actor.dart';
import 'package:wiki_movies/infrastructure/mappers/actor_mapper.dart';
import 'package:wiki_movies/infrastructure/models/moviedb/credits_response.dart';
import 'package:dio/dio.dart';

class ActorMoviedbDatasource extends ActorsDatasource{

  final dio = Dio(BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.movieDBKey,
        'language': 'es-MX'
      }
    ));


  @override
  Future<List<Actor>> getActorsByMovie(String movieId) async{
    final response = await dio.get('/movie/$movieId/credits');

    final castResponse = CreditsResponse.fromJson(response.data);

    List<Actor> actors = castResponse.cast.map(
      (cast) => ActorMapper.castToEntity(cast)
    ).toList();

    return actors;
  }
}