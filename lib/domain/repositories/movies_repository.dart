import 'package:wiki_movies/domain/entities/movie.dart';

//LLama el DataSource donde esta el origen de los datos
//No llamamos el Datasource directamente, si no que por medio del repositorio
abstract class MoviesRepository {

  Future<List<Movie>>getNowPlaying({int page = 1}); //Metodo aun no definido que traera las peliculas en cartelera

  Future<List<Movie>>getPopular({int page = 1});

  Future<List<Movie>>getUpcoming({int page = 1});

  Future<List<Movie>>getTopRated({int page = 1});

  Future<Movie> getMovieById(String id);

  Future<List<Movie>>searchMovies(String query);
  
}