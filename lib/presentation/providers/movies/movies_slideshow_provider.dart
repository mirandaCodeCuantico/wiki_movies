import 'package:wiki_movies/domain/entities/movie.dart';
import 'package:wiki_movies/presentation/providers/movies/movies_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final moviesSlideshowProvider = Provider<List<Movie>>((ref) {
  final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
  if(nowPlayingMovies.isEmpty) return [];

  //sublist (Para recorrer un arreglo, recibe un incio y un fin)
  return nowPlayingMovies.sublist(0,6);
});