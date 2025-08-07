import 'package:wiki_movies/domain/datasources/actors_datasource.dart';
import 'package:wiki_movies/domain/entities/actor.dart';
import 'package:wiki_movies/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository{

  final ActorsDatasource datasource;

  ActorRepositoryImpl(this.datasource);
  
  @override
  Future<List<Actor>> getActorsByMovie(String movieId) async{
    return datasource.getActorsByMovie(movieId);
  }
}