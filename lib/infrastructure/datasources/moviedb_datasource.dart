//Esta clase esta creada solo para las interacciones con la API
import 'package:wiki_movies/config/constants/environment.dart';
import 'package:wiki_movies/domain/datasources/movies_datasource.dart';
import 'package:wiki_movies/domain/entities/movie.dart';
import 'package:wiki_movies/infrastructure/mappers/movie_mapper.dart';
import 'package:wiki_movies/infrastructure/models/moviedb/movie_details.dart';
import 'package:wiki_movies/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:dio/dio.dart';

class MoviedbDatasource extends MoviesDatasource{

  //*Cliente de peticiones http de la API de la que estamos consumiendo
  final dio = Dio(BaseOptions(
    baseUrl: 'https://api.themoviedb.org/3', //*Url base de todas las peticiones que deseemos realizar a la API
    queryParameters: {
      'api_key': Environment.movieDBKey,
      'language': 'es-MX'
    } 
  ));

  //*Metodo que regrasara el listado de peliculas, para esto se hace una peticion a la API de la que estamos consumiendo
  List<Movie> _jsonToMovies(Map<String,dynamic> json){
    final movieDBResponse = MovieDbResponse.fromJson(json);

    final List<Movie> movies = movieDBResponse.results
    .where((moviedb) => moviedb.posterPath != 'No-poster')
    .map(
      (moviedb) => MovieMapper.movieDbToEntity(moviedb)
    ).toList();

    return movies;
  }

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    
    final response = await dio.get('/movie/now_playing',
      queryParameters: {
        'page': page
      }
    );
    return _jsonToMovies(response.data);
  }
  
  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
  final response = await dio.get('/movie/popular',
      queryParameters: {
        'page': page
      }
    );
    return _jsonToMovies(response.data);
  }
  
  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get('/movie/top_rated',
      queryParameters: {
        'page': page
      }
    );
    return _jsonToMovies(response.data);
  }
  
  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
    final response = await dio.get('/movie/upcoming',
      queryParameters: {
        'page': page
      }
    );
    return _jsonToMovies(response.data);
  }
  
  @override
  Future<Movie> getMovieById(String id) async {
    final response = await dio.get('/movie/$id');
    if(response.statusCode != 200) throw Exception('Error al obtener la pelicula: $id');

    final movieDetails = MovieDetails.fromJson(response.data);

    final Movie movie = MovieMapper.movieDetailsToEntity(movieDetails);

    return movie;
  }
  
  @override
  Future<List<Movie>> searchMovies(String query) async{
    if(query.isEmpty) return [];
    final response = await dio.get('/search/movie',
      queryParameters: {
        'query': query
      }
    );
    return _jsonToMovies(response.data);
  }
}