import 'package:wiki_movies/domain/entities/movie.dart';

//Este es el origen de los datos 
abstract class MoviesDatasource {

  Future<List<Movie>>getNowPlaying({int page = 1}); //Metodo aun no definido que traera las peliculas en cartelera

  Future<List<Movie>>getPopular({int page = 1}); //Metodo aun no definido que traera las peliculas populares

  Future<List<Movie>>getUpcoming({int page = 1});

  Future<List<Movie>>getTopRated({int page = 1});

  Future<Movie> getMovieById(String id);

  Future<List<Movie>> searchMovies(String query);
  
}