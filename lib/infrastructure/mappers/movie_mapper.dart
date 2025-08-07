import 'package:wiki_movies/domain/entities/movie.dart';
import 'package:wiki_movies/infrastructure/models/moviedb/movie_details.dart';
import 'package:wiki_movies/infrastructure/models/moviedb/movie_moviedb.dart';

//Crear una pelicula basado en el objeto que vamos a subir
//En este caso la API con la que se este trabajando
class MovieMapper {

  static Movie movieDbToEntity(MovieFromMovieDb movieDB) => Movie(
    adult: movieDB.adult, 
    backdropPath: (movieDB.backdropPath != '') 
        ? 'https://image.tmdb.org/t/p/w500${movieDB.backdropPath}'
        : 'https://cdn11.bigcommerce.com/s-nq6l4syi/images/stencil/1280x1280/products/61819/95190/77691-1024__86259.1535375329.jpg?c=2?imbypass=on', 
    genreIds: movieDB.genreIds.map((e) => e.toString()).toList(), 
    id: movieDB.id, 
    originalLanguage: movieDB.originalLanguage, 
    originalTitle: movieDB.originalTitle, 
    overview: movieDB.overview, 
    popularity: movieDB.popularity, 
    posterPath: movieDB.posterPath == "Image not found"
      ? 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_640.png'
      :  movieDB.posterPath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${movieDB.posterPath}'
        : '',
    releaseDate: movieDB.releaseDate ?? DateTime.now(), 
    title: movieDB.title, 
    video: movieDB.video, 
    voteAverage: movieDB.voteAverage, 
    voteCount: movieDB.voteCount
  );

  static Movie movieDetailsToEntity(MovieDetails movieDB) => Movie(
    adult: movieDB.adult, 
    backdropPath: (movieDB.backdropPath != '') 
        ? 'https://image.tmdb.org/t/p/w500${movieDB.backdropPath}'
        : 'https://cdn11.bigcommerce.com/s-nq6l4syi/images/stencil/1280x1280/products/61819/95190/77691-1024__86259.1535375329.jpg?c=2?imbypass=on', 
    genreIds: movieDB.genres.map((e) => e.name).toList(), 
    id: movieDB.id, 
    originalLanguage: movieDB.originalLanguage, 
    originalTitle: movieDB.originalTitle, 
    overview: movieDB.overview, 
    popularity: movieDB.popularity, 
    posterPath: (movieDB.posterPath != '')
        ? 'https://image.tmdb.org/t/p/w500${movieDB.posterPath}'
        : 'No-poster', 
    releaseDate: movieDB.releaseDate, 
    title: movieDB.title, 
    video: movieDB.video, 
    voteAverage: movieDB.voteAverage, 
    voteCount: movieDB.voteCount
  );
}